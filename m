From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemc: default SC_CPLUSPLUS to C++17 in installed headers
Date: Thu, 01 Oct 2026 18:51:23 +0000
Message-ID: <569106.c5938320380@nixpkgs.nixlore.dev>
In-Reply-To: <569106@nixpkgs.nixlore.dev>
References: <569106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569106#issuecomment-5938320380
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@atalii yeah sure, I should've stated it earlier. It's a fix for verilator failing to build. ([hydra build](https://hydra.nixos.org/build/347291448), [logs](https://hydra.nixos.org/build/347291448/step/2/log))

```
-- Verilator hello-world simple example
-- VERILATE & COMPILE ------
/build/source/bin/verilator -sc --exe --build -j top.v sc_main.cpp
make[2]: Entering directory '/build/source/examples/make_hello_sc/obj_dir'
g++  -I.  -MMD -I/build/source/include -I/build/source/include/vltstd -DVERILATOR=1 -DVM_COVERAGE=0 -DVM_SC=1 -DVM_TIMING=0 -DVM_TRACE=0 -DVM_TRACE_FST=0 -DVM_TRACE_VCD=0 -DVM_TRACE_SAIF=0 -DVM_VPI=0 -faligned-new -fcf-protection=none -Wno-bool-operation -Wno-int-in-bool-context -Wno-shadow -Wno-sign-compare -Wno-subobject-linkage -Wno-tautological-compare -Wno-uninitialized -Wno-unused-but-set-parameter -Wno-unused-but-set-variable -Wno-unused-parameter -Wno-unused-variable      -I/nix/store/ks0anqcc12j5ys747iyrj2cm5sn6fg7m-systemc-3.0.2/include  -Os  -c -o sc_main.o ../sc_main.cpp
g++ -Os  -I.  -MMD -I/build/source/include -I/build/source/include/vltstd -DVERILATOR=1 -DVM_COVERAGE=0 -DVM_SC=1 -DVM_TIMING=0 -DVM_TRACE=0 -DVM_TRACE_FST=0 -DVM_TRACE_VCD=0 -DVM_TRACE_SAIF=0 -DVM_VPI=0 -faligned-new -fcf-protection=none -Wno-bool-operation -Wno-int-in-bool-context -Wno-shadow -Wno-sign-compare -Wno-subobject-linkage -Wno-tautological-compare -Wno-uninitialized -Wno-unused-but-set-parameter -Wno-unused-but-set-variable -Wno-unused-parameter -Wno-unused-variable      -I/nix/store/ks0anqcc12j5ys747iyrj2cm5sn6fg7m-systemc-3.0.2/include  -c -o verilated.o /build/source/include/verilated.cpp
g++     -L/nix/store/ks0anqcc12j5ys747iyrj2cm5sn6fg7m-systemc-3.0.2/lib Vt_a2_first_sc__main.o verilated.o verilated_vcd_c.o verilated_threads.o Vt_a2_first_sc__ALL.a    -pthread -lpthread -latomic  -lsystemc -o Vt_a2_first_sc
/nix/store/y5sgl0vvrpbcwgjwpjs60r1hg0gi7i0n-binutils-2.46/bin/ld.bfd: Vt_a2_first_sc__main.o: in function `__static_initialization_and_destruction_0()':
Vt_a2_first_sc__main.cpp:(.text+0x5d2): undefined reference to `sc_core::sc_api_version_3_0_2_cxx202002L::sc_api_version_3_0_2_cxx202002L(sc_core::sc_writer_policy, bool)'
/nix/store/y5sgl0vvrpbcwgjwpjs60r1hg0gi7i0n-binutils-2.46/bin/ld.bfd: verilated.o: in function `__static_initialization_and_destruction_0()':
verilated.cpp:(.text+0x1b9fa): undefined reference to `sc_core::sc_api_version_3_0_2_cxx202002L::sc_api_version_3_0_2_cxx202002L(sc_core::sc_writer_policy, bool)'
/nix/store/y5sgl0vvrpbcwgjwpjs60r1hg0gi7i0n-binutils-2.46/bin/ld.bfd: verilated_vcd_c.o: in function `__static_initialization_and_destruction_0()':
verilated_vcd_c.cpp:(.text+0x571f): undefined reference to `sc_core::sc_api_version_3_0_2_cxx202002L::sc_api_version_3_0_2_cxx202002L(sc_core::sc_writer_policy, bool)'
/nix/store/y5sgl0vvrpbcwgjwpjs60r1hg0gi7i0n-binutils-2.46/bin/ld.bfd: verilated_threads.o: in function `__static_initialization_and_destruction_0()':
verilated_threads.cpp:(.text+0x1882): undefined reference to `sc_core::sc_api_version_3_0_2_cxx202002L::sc_api_version_3_0_2_cxx202002L(sc_core::sc_writer_policy, bool)'
/nix/store/y5sgl0vvrpbcwgjwpjs60r1hg0gi7i0n-binutils-2.46/bin/ld.bfd: Vt_a2_first_sc__ALL.a(Vt_a2_first_sc__ALL.o): in function `__static_initialization_and_destruction_0()':
Vt_a2_first_sc__ALL.cpp:(.text+0x35c3): undefined reference to `sc_core::sc_api_version_3_0_2_cxx202002L::sc_api_version_3_0_2_cxx202002L(sc_core::sc_writer_policy, bool)'
collect2: error: ld returned 1 exit status
make[1]: *** [Vt_a2_first_sc.mk:67: Vt_a2_first_sc] Error 1
rm Vt_a2_first_sc__ALL.verilator_deplist.tmp
driver: Leaving directory '/build/source/test_regress/obj_vlt/t_a2_first_sc'
%Warning: vlt/t_a2_first_sc: Exec of make failed: make[1]: warning: -j96 forced in submake: resetting jobserver mode.
vlt/t_a2_first_sc: %Error: Exec of make failed: make[1]: warning: -j96 forced in submake: resetting jobserver mode.
vlt/t_a2_first_sc: FAILED: Exec of make failed: make[1]: warning: -j96 forced in submake: resetting jobserver mode.
==SUMMARY: Passed 0  Failed 1  Time 0:09

======================================================================
#vlt/t_a2_first_sc: %Error: Exec of make failed: make[1]: warning: -j96 forced in submake: resetting jobserver mode.
		make && test_regress/t/t_a2_first_sc.py  --vlt
==TESTS DONE, FAILED: Passed 0  Failed 1  Time 0:09
make: *** [Makefile:179: smoke-test] Error 10
make: *** Waiting for unfinished jobs....
g++ -Os  -I.  -MMD -I/build/source/include -I/build/source/include/vltstd -DVERILATOR=1 -DVM_COVERAGE=0 -DVM_SC=1 -DVM_TIMING=0 -DVM_TRACE=0 -DVM_TRACE_FST=0 -DVM_TRACE_VCD=0 -DVM_TRACE_SAIF=0 -DVM_VPI=0 -faligned-new -fcf-protection=none -Wno-bool-operation -Wno-int-in-bool-context -Wno-shadow -Wno-sign-compare -Wno-subobject-linkage -Wno-tautological-compare -Wno-uninitialized -Wno-unused-but-set-parameter -Wno-unused-but-set-variable -Wno-unused-parameter -Wno-unused-variable      -I/nix/store/ks0anqcc12j5ys747iyrj2cm5sn6fg7m-systemc-3.0.2/include  -c -o verilated_threads.o /build/source/include/verilated_threads.cpp
python3 /build/source/bin/verilator_includer -DVL_INCLUDE_OPT=include Vtop.cpp Vtop___024root__0.cpp Vtop___024root__Slow.cpp Vtop___024root__0__Slow.cpp Vtop__Syms__Slow.cpp > Vtop__ALL.cpp
g++ -Os  -I.  -MMD -I/build/source/include -I/build/source/include/vltstd -DVERILATOR=1 -DVM_COVERAGE=0 -DVM_SC=1 -DVM_TIMING=0 -DVM_TRACE=0 -DVM_TRACE_FST=0 -DVM_TRACE_VCD=0 -DVM_TRACE_SAIF=0 -DVM_VPI=0 -faligned-new -fcf-protection=none -Wno-bool-operation -Wno-int-in-bool-context -Wno-shadow -Wno-sign-compare -Wno-subobject-linkage -Wno-tautological-compare -Wno-uninitialized -Wno-unused-but-set-parameter -Wno-unused-but-set-variable -Wno-unused-parameter -Wno-unused-variable      -I/nix/store/ks0anqcc12j5ys747iyrj2cm5sn6fg7m-systemc-3.0.2/include  -c -o Vtop__ALL.o Vtop__ALL.cpp
g++     -L/nix/store/ks0anqcc12j5ys747iyrj2cm5sn6fg7m-systemc-3.0.2/lib sc_main.o verilated.o verilated_threads.o Vtop__ALL.a    -pthread -lpthread -latomic  -lsystemc -o Vtop
/nix/store/y5sgl0vvrpbcwgjwpjs60r1hg0gi7i0n-binutils-2.46/bin/ld.bfd: Vtop__ALL.a(Vtop__ALL.o): in function `_GLOBAL__sub_I_Vtop__ALL.cpp':
Vtop__ALL.cpp:(.text.startup+0xc): undefined reference to `sc_core::sc_api_version_3_0_2_cxx202002L::sc_api_version_3_0_2_cxx202002L(sc_core::sc_writer_policy, bool)'
/nix/store/y5sgl0vvrpbcwgjwpjs60r1hg0gi7i0n-binutils-2.46/bin/ld.bfd: sc_main.o: in function `_GLOBAL__sub_I_sc_main.cpp':
sc_main.cpp:(.text.startup+0xc): undefined reference to `sc_core::sc_api_version_3_0_2_cxx202002L::sc_api_version_3_0_2_cxx202002L(sc_core::sc_writer_policy, bool)'
/nix/store/y5sgl0vvrpbcwgjwpjs60r1hg0gi7i0n-binutils-2.46/bin/ld.bfd: verilated.o: in function `_GLOBAL__sub_I_verilated.cpp':
verilated.cpp:(.text.startup+0x12): undefined reference to `sc_core::sc_api_version_3_0_2_cxx202002L::sc_api_version_3_0_2_cxx202002L(sc_core::sc_writer_policy, bool)'
/nix/store/y5sgl0vvrpbcwgjwpjs60r1hg0gi7i0n-binutils-2.46/bin/ld.bfd: verilated_threads.o: in function `_GLOBAL__sub_I_verilated_threads.cpp':
verilated_threads.cpp:(.text.startup+0x10b): undefined reference to `sc_core::sc_api_version_3_0_2_cxx202002L::sc_api_version_3_0_2_cxx202002L(sc_core::sc_writer_policy, bool)'
collect2: error: ld returned 1 exit status
make[2]: *** [Vtop.mk:66: Vtop] Error 1
rm Vtop__ALL.verilator_deplist.tmp
make[2]: Leaving directory '/build/source/examples/make_hello_sc/obj_dir'
%Error: 'make -C obj_dir -f Vtop.mk' exited with 2
        ... See the manual at https://verilator.org/verilator_doc.html?v=5.052 for more assistance.
%Error: Command Failed ulimit -s unlimited 2>/dev/null; exec /build/source/bin/verilator_bin -sc --exe --build -j top.v sc_main.cpp
make[1]: *** [Makefile:47: run] Error 2
make[1]: Leaving directory '/build/source/examples/make_hello_sc'
make: *** [Makefile:189: examples] Error 10
```
