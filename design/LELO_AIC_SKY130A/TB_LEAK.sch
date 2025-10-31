v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
B 2 610 -740 1410 -340 {flags=graph
y1=-16
y2=-8
ypos1=0
ypos2=2
divy=5
subdivy=8
unity=1
x1=-50
x2=150
divx=5
subdivx=4
xlabmag=1.0
ylabmag=1.0
node="i(leakage)
i(leakage_lvt)"
color="4 5"
dataset=-1
unitx=1
logx=0
logy=1
hilight_wave=0}
T {Leakage over temperature} 350 -850 0 0 1 1 {}
N 520 -370 570 -370 {lab=0}
N 570 -370 570 -340 {lab=0}
N 520 -340 570 -340 {lab=0}
N 480 -370 480 -340 {lab=0}
N 480 -340 520 -340 {lab=0}
N 340 -340 480 -340 {lab=0}
N 340 -400 520 -400 {lab=#net1}
N 520 -480 570 -480 {lab=0}
N 520 -450 570 -450 {lab=0}
N 480 -480 480 -450 {lab=0}
N 480 -450 520 -450 {lab=0}
N 340 -450 480 -450 {lab=0}
N 340 -510 520 -510 {lab=#net2}
N 570 -480 570 -450 {lab=0}
C {JNW_TR_SKY130A/JNWTR_NCHDL.sym} 480 -370 0 0 {name=x1 }
C {devices/vsource.sym} 340 -370 0 0 {name=V1 value=1.8 savecurrent=false}
C {devices/lab_wire.sym} 430 -340 0 0 {name=p1 sig_type=std_logic lab=0}
C {devices/code_shown.sym} 80 -770 0 0 {name=s1 only_toplevel=false value="
.lib "../../../tech/ngspice/corners.spi" Att
.lib "../../../tech/ngspice/temperature.spi" Tt
.lib "../../../tech/ngspice/supply.spi" Vl
.option method=gear reltol=1e-6 gmin=1e-15
.save i(v1) i(v2)
.control
optran 0 0 0 10n 1u 0
op
write TB_LEAK_OP.raw

dc temp -50 150 10

let leakage= -i(v1)
let leakage_lvt = -i(v2)
write TB_LEAK_TEMP.raw

exit
.endc
.end

"}
C {devices/lab_wire.sym} 430 -450 0 0 {name=p2 sig_type=std_logic lab=0}
C {devices/vsource.sym} 340 -480 0 0 {name=V2 value=1.8 savecurrent=false}
C {sky130_fd_pr/nfet_01v8_lvt.sym} 500 -480 0 0 {name=M1
W=0.9
L=0.16
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8_lvt
spiceprefix=X
}
