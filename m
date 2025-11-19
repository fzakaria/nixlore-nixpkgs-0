From: "dixslyf" <dixslyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia: build from source on aarch64-darwin
Date: Wed, 19 Nov 2025 14:31:24 +0000
Message-ID: <444056.c3553014398@nixpkgs.nixlore.dev>
In-Reply-To: <444056@nixpkgs.nixlore.dev>
References: <444056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444056#issuecomment-3553014398
X-GitHub-Login: dixslyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's complaining about `ld-classic`, I'll take a look... sorry for not testing before requesting your review. Hoping to get this across the finish line soon!

No worries!

Anyway, from my x86_64-linux machine:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444056`
Commit: `7fb53dba4a080d0951c5a6d6aaa9a7be7f5ac26c`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- julia (julia-stable, julia_112)
- julia_110
- julia_111

---

Error logs: `x86_64-linux`

julia
<pre>   [20] macro expansion
      @ ./timing.jl:689 [inlined]
   [21] runtests(name::String, path::String, isolate::Bool; seed::UInt128)
      @ Main /nix/store/pndabm5npcjzmqq7ajwvb5lb2z7ga8gr-julia-1.12.1/share/julia/test/testdefs.jl:24
   [22] runtests
      @ /nix/store/pndabm5npcjzmqq7ajwvb5lb2z7ga8gr-julia-1.12.1/share/julia/test/testdefs.jl:5 [inlined]
   [23] (::Distributed.var&quot;#handle_msg##4#handle_msg##5&quot;{Distributed.CallMsg{:call_fetch}})()
      @ Distributed /nix/store/pndabm5npcjzmqq7ajwvb5lb2z7ga8gr-julia-1.12.1/share/julia/stdlib/v1.12/Distributed/src/process_messages.jl:287
   [24] run_work_thunk(thunk::Distributed.var&quot;#handle_msg##4#handle_msg##5&quot;{Distributed.CallMsg{:call_fetch}}, print_error::Bool)
      @ Distributed /nix/store/pndabm5npcjzmqq7ajwvb5lb2z7ga8gr-julia-1.12.1/share/julia/stdlib/v1.12/Distributed/src/process_messages.jl:70
   [25] (::Distributed.var&quot;#handle_msg##2#handle_msg##3&quot;{Distributed.CallMsg{:call_fetch}, Distributed.MsgHeader, Sockets.TCPSocket})()
      @ Distributed /nix/store/pndabm5npcjzmqq7ajwvb5lb2z7ga8gr-julia-1.12.1/share/julia/stdlib/v1.12/Distributed/src/process_messages.jl:287
Error in testset rebinding:
Test Failed at /nix/store/pndabm5npcjzmqq7ajwvb5lb2z7ga8gr-julia-1.12.1/share/julia/test/rebinding.jl:195
  Expression: ImportTest.f_use_binding1()
    Expected: UndefVarError
  No exception thrown

ERROR: LoadError: Test run finished with errors
in expression starting at /nix/store/pndabm5npcjzmqq7ajwvb5lb2z7ga8gr-julia-1.12.1/share/julia/test/runtests.jl:92</pre>

julia_110
<pre>[ 95%] Building CXX object CMakeFiles/SPQR.dir/Source/spqr_trapezoidal.cpp.o
[ 97%] Building CXX object CMakeFiles/SPQR.dir/Source/spqr_type.cpp.o
[100%] Linking CXX shared library libspqr.so
[100%] Built target SPQR
[100%] Built target SPQR
Install the project...
-- Install configuration: &quot;Release&quot;
-- Installing: /build/julia-1.10.10/usr/lib/libspqr.so.4.2.1
-- Installing: /build/julia-1.10.10/usr/lib/libspqr.so.4
-- Set non-toolchain portion of runtime path of &quot;/build/julia-1.10.10/usr/lib/libspqr.so.4.2.1&quot; to &quot;$ORIGIN&quot;
-- Installing: /build/julia-1.10.10/usr/lib/libspqr.so
-- Installing: /build/julia-1.10.10/usr/include/SuiteSparseQR_C.h
-- Installing: /build/julia-1.10.10/usr/include/SuiteSparseQR_definitions.h
-- Installing: /build/julia-1.10.10/usr/include/SuiteSparseQR.hpp
-- Installing: /build/julia-1.10.10/usr/lib/cmake/SPQR/SPQRTargets.cmake
-- Installing: /build/julia-1.10.10/usr/lib/cmake/SPQR/SPQRTargets-release.cmake
-- Installing: /build/julia-1.10.10/usr/lib/cmake/SPQR/SPQRConfig.cmake
-- Installing: /build/julia-1.10.10/usr/lib/cmake/SPQR/SPQRConfigVersion.cmake
-- Installing: /build/julia-1.10.10/usr/lib/pkgconfig/SPQR.pc
make: *** [Makefile:79: julia-deps] Error 2</pre>

julia_111
<pre>-- Installing: /build/julia-1.11.7/usr/lib/librbio.so
-- Installing: /build/julia-1.11.7/usr/include/suitesparse/RBio.h
-- Installing: /build/julia-1.11.7/usr/lib/cmake/RBio/RBioTargets.cmake
-- Installing: /build/julia-1.11.7/usr/lib/cmake/RBio/RBioTargets-release.cmake
-- Installing: /build/julia-1.11.7/usr/lib/cmake/RBio/RBioConfig.cmake
-- Installing: /build/julia-1.11.7/usr/lib/cmake/RBio/RBioConfigVersion.cmake
-- Installing: /build/julia-1.11.7/usr/lib/pkgconfig/RBio.pc
-- Installing: /build/julia-1.11.7/usr/lib/libspqr.so.4.3.3
-- Installing: /build/julia-1.11.7/usr/lib/libspqr.so.4
-- Set non-toolchain portion of runtime path of &quot;/build/julia-1.11.7/usr/lib/libspqr.so.4.3.3&quot; to &quot;$ORIGIN&quot;
-- Installing: /build/julia-1.11.7/usr/lib/libspqr.so
-- Installing: /build/julia-1.11.7/usr/include/suitesparse/SuiteSparseQR_C.h
-- Installing: /build/julia-1.11.7/usr/include/suitesparse/SuiteSparseQR_definitions.h
-- Installing: /build/julia-1.11.7/usr/include/suitesparse/SuiteSparseQR.hpp
-- Installing: /build/julia-1.11.7/usr/lib/cmake/SPQR/SPQRTargets.cmake
-- Installing: /build/julia-1.11.7/usr/lib/cmake/SPQR/SPQRTargets-release.cmake
-- Installing: /build/julia-1.11.7/usr/lib/cmake/SPQR/SPQRConfig.cmake
-- Installing: /build/julia-1.11.7/usr/lib/cmake/SPQR/SPQRConfigVersion.cmake
-- Installing: /build/julia-1.11.7/usr/lib/pkgconfig/SPQR.pc
make: *** [Makefile:79: julia-deps] Error 2</pre>

Full logs:
- [julia-x86_64-linux.log](https://github.com/user-attachments/files/23630143/julia-x86_64-linux.log)
- [julia_110-x86_64-linux.log](https://github.com/user-attachments/files/23630150/julia_110-x86_64-linux.log)
- [julia_111-x86_64-linux.log](https://github.com/user-attachments/files/23630155/julia_111-x86_64-linux.log)

Julia 1.12 does build, but has a test failure.

1.10 and 1.11 both fail with the same error:

<pre>
[01m[Kgetarch_2nd.c:[m[K In function '[01m[Kmain[m[K':
[01m[Kgetarch_2nd.c:22:35:[m[K [01;31m[Kerror: [m[K'[01m[KSGEMM_DEFAULT_UNROLL_M[m[K' undeclared (first use in this function); did you mean '[01m[KSBGEMM_DEFAULT_UNROLL_M[m[K'?
   22 |     printf("SGEMM_UNROLL_M=%d\n", [01;31m[KSGEMM_DEFAULT_UNROLL_M[m[K);
      |                                   [01;31m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                   [32m[KSBGEMM_DEFAULT_UNROLL_M[m[K
[01m[Kgetarch_2nd.c:22:35:[m[K [01;36m[Knote: [m[Keach undeclared identifier is reported only once for each function it appears in
[01m[Kgetarch_2nd.c:23:35:[m[K [01;31m[Kerror: [m[K'[01m[KSGEMM_DEFAULT_UNROLL_N[m[K' undeclared (first use in this function); did you mean '[01m[KSBGEMM_DEFAULT_UNROLL_N[m[K'?
   23 |     printf("SGEMM_UNROLL_N=%d\n", [01;31m[KSGEMM_DEFAULT_UNROLL_N[m[K);
      |                                   [01;31m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                   [32m[KSBGEMM_DEFAULT_UNROLL_N[m[K
[01m[Kgetarch_2nd.c:24:35:[m[K [01;31m[Kerror: [m[K'[01m[KDGEMM_DEFAULT_UNROLL_M[m[K' undeclared (first use in this function); did you mean '[01m[KXGEMM_DEFAULT_UNROLL_M[m[K'?
   24 |     printf("DGEMM_UNROLL_M=%d\n", [01;31m[KDGEMM_DEFAULT_UNROLL_M[m[K);
      |                                   [01;31m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                   [32m[KXGEMM_DEFAULT_UNROLL_M[m[K
[01m[Kgetarch_2nd.c:25:35:[m[K [01;31m[Kerror: [m[K'[01m[KDGEMM_DEFAULT_UNROLL_N[m[K' undeclared (first use in this function); did you mean '[01m[KXGEMM_DEFAULT_UNROLL_N[m[K'?
   25 |     printf("DGEMM_UNROLL_N=%d\n", [01;31m[KDGEMM_DEFAULT_UNROLL_N[m[K);
      |                                   [01;31m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                   [32m[KXGEMM_DEFAULT_UNROLL_N[m[K
[01m[Kgetarch_2nd.c:29:35:[m[K [01;31m[Kerror: [m[K'[01m[KCGEMM_DEFAULT_UNROLL_M[m[K' undeclared (first use in this function); did you mean '[01m[KXGEMM_DEFAULT_UNROLL_M[m[K'?
   29 |     printf("CGEMM_UNROLL_M=%d\n", [01;31m[KCGEMM_DEFAULT_UNROLL_M[m[K);
      |                                   [01;31m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                   [32m[KXGEMM_DEFAULT_UNROLL_M[m[K
[01m[Kgetarch_2nd.c:30:35:[m[K [01;31m[Kerror: [m[K'[01m[KCGEMM_DEFAULT_UNROLL_N[m[K' undeclared (first use in this function); did you mean '[01m[KXGEMM_DEFAULT_UNROLL_N[m[K'?
   30 |     printf("CGEMM_UNROLL_N=%d\n", [01;31m[KCGEMM_DEFAULT_UNROLL_N[m[K);
      |                                   [01;31m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                   [32m[KXGEMM_DEFAULT_UNROLL_N[m[K
[01m[Kgetarch_2nd.c:31:35:[m[K [01;31m[Kerror: [m[K'[01m[KZGEMM_DEFAULT_UNROLL_M[m[K' undeclared (first use in this function); did you mean '[01m[KXGEMM_DEFAULT_UNROLL_M[m[K'?
   31 |     printf("ZGEMM_UNROLL_M=%d\n", [01;31m[KZGEMM_DEFAULT_UNROLL_M[m[K);
      |                                   [01;31m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                   [32m[KXGEMM_DEFAULT_UNROLL_M[m[K
[01m[Kgetarch_2nd.c:32:35:[m[K [01;31m[Kerror: [m[K'[01m[KZGEMM_DEFAULT_UNROLL_N[m[K' undeclared (first use in this function); did you mean '[01m[KXGEMM_DEFAULT_UNROLL_N[m[K'?
   32 |     printf("ZGEMM_UNROLL_N=%d\n", [01;31m[KZGEMM_DEFAULT_UNROLL_N[m[K);
      |                                   [01;31m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                   [32m[KXGEMM_DEFAULT_UNROLL_N[m[K
[01m[Kgetarch_2nd.c:79:50:[m[K [01;31m[Kerror: [m[K'[01m[KSGEMM_DEFAULT_Q[m[K' undeclared (first use in this function); did you mean '[01m[KSBGEMM_DEFAULT_Q[m[K'?
   79 |     printf("#define SLOCAL_BUFFER_SIZE\t%ld\n", ([01;31m[KSGEMM_DEFAULT_Q[m[K * SGEMM_DEFAULT_UNROLL_N * 4 * 1 *  sizeof(float)));
      |                                                  [01;31m[K^~~~~~~~~~~~~~~[m[K
      |                                                  [32m[KSBGEMM_DEFAULT_Q[m[K
[01m[Kgetarch_2nd.c:80:50:[m[K [01;31m[Kerror: [m[K'[01m[KDGEMM_DEFAULT_Q[m[K' undeclared (first use in this function); did you mean '[01m[KSBGEMM_DEFAULT_Q[m[K'?
   80 |     printf("#define DLOCAL_BUFFER_SIZE\t%ld\n", ([01;31m[KDGEMM_DEFAULT_Q[m[K * DGEMM_DEFAULT_UNROLL_N * 2 * 1 *  sizeof(double)));
      |                                                  [01;31m[K^~~~~~~~~~~~~~~[m[K
      |                                                  [32m[KSBGEMM_DEFAULT_Q[m[K
[01m[Kgetarch_2nd.c:81:50:[m[K [01;31m[Kerror: [m[K'[01m[KCGEMM_DEFAULT_Q[m[K' undeclared (first use in this function); did you mean '[01m[KSBGEMM_DEFAULT_Q[m[K'?
   81 |     printf("#define CLOCAL_BUFFER_SIZE\t%ld\n", ([01;31m[KCGEMM_DEFAULT_Q[m[K * CGEMM_DEFAULT_UNROLL_N * 4 * 2 *  sizeof(float)));
      |                                                  [01;31m[K^~~~~~~~~~~~~~~[m[K
      |                                                  [32m[KSBGEMM_DEFAULT_Q[m[K
[01m[Kgetarch_2nd.c:82:50:[m[K [01;31m[Kerror: [m[K'[01m[KZGEMM_DEFAULT_Q[m[K' undeclared (first use in this function); did you mean '[01m[KSBGEMM_DEFAULT_Q[m[K'?
   82 |     printf("#define ZLOCAL_BUFFER_SIZE\t%ld\n", ([01;31m[KZGEMM_DEFAULT_Q[m[K * ZGEMM_DEFAULT_UNROLL_N * 2 * 2 *  sizeof(double)));
      |                                                  [01;31m[K^~~~~~~~~~~~~~~[m[K
      |                                                  [32m[KSBGEMM_DEFAULT_Q[m[K
make[3]: *** [Makefile.prebuild:86: getarch_2nd] Error 1
Makefile:174: *** OpenBLAS: Detecting CPU failed. Please set TARGET explicitly, e.g. make TARGET=your_cpu_target. Please read README for the detail..  Stop.
\033[33;1m*** Clean the OpenBLAS build with 'make -C deps clean-openblas'. Rebuild with 'make OPENBLAS_USE_THREAD=0' if OpenBLAS had trouble linking libpthread.so, and with 'make OPENBLAS_TARGET_ARCH=NEHALEM' if there were errors building SandyBridge support. Both these options can also be used simultaneously. ***\033[0m
</pre>

Interestingly, I also encounter the same error when building these packages on `master` (without this PR). I believe the error is the same as https://github.com/NixOS/nixpkgs/pull/443877#issuecomment-3319300337. @GaetanLepage Did you ever manage to figure this out?
