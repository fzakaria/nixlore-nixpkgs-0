From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvmaf: 3.0.0 -> 3.2.0
Date: Mon, 06 Apr 2026 16:42:35 +0000
Message-ID: <506105.c4193550713@nixpkgs.nixlore.dev>
In-Reply-To: <506105@nixpkgs.nixlore.dev>
References: <506105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506105#issuecomment-4193550713
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on x86_64-linux.

```
libvmaf> In file included from /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/immintrin.h:43,
libvmaf>                  from ../src/feature/common/convolution_avx.c:19:
libvmaf> In function '_mm256_mul_ps',
libvmaf>     inlined from 'convolution_f32_avx_s_1d_h_scanline' at ../src/feature/common/convolution_avx.c:136:10:
libvmaf> /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avxintrin.h:304:10: warning: 'f4' may be used uninitialized [-Wmaybe-uninitialized]
libvmaf>   304 |   return (__m256) ((__v8sf)__A * (__v8sf)__B);
libvmaf>       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
libvmaf> ../src/feature/common/convolution_avx.c: In function 'convolution_f32_avx_s_1d_h_scanline':
libvmaf> ../src/feature/common/convolution_avx.c:66:48: note: 'f4' was declared here
libvmaf>    66 |                         __m256 f0, f1, f2, f3, f4, f5, f6, f7, f8;
libvmaf>       |                                                ^~
libvmaf> In function '_mm256_mul_ps',
libvmaf>     inlined from 'convolution_f32_avx_s_1d_v_scanline' at ../src/feature/common/convolution_avx.c:508:10,
libvmaf>     inlined from 'convolution_f32_avx_s_1d' at ../src/feature/common/convolution_avx.c:810:3:
libvmaf> /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avxintrin.h:304:10: warning: 'f4' may be used uninitialized [-Wmaybe-uninitialized]
libvmaf>   304 |   return (__m256) ((__v8sf)__A * (__v8sf)__B);
libvmaf>       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
libvmaf> ../src/feature/common/convolution_avx.c: In function 'convolution_f32_avx_s_1d':
libvmaf> ../src/feature/common/convolution_avx.c:438:48: note: 'f4' was declared here
libvmaf>   438 |                         __m256 f0, f1, f2, f3, f4, f5, f6, f7, f8;
libvmaf>       |                                                ^~
libvmaf> In function '_mm256_mul_ps',
libvmaf>     inlined from 'convolution_f32_avx_s_1d_v_sq_scanline' at ../src/feature/common/convolution_avx.c:1224:10,
libvmaf>     inlined from 'convolution_f32_avx_s_1d_sq' at ../src/feature/common/convolution_avx.c:1561:3:
libvmaf> /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avxintrin.h:304:10: warning: 'f4' may be used uninitialized [-Wmaybe-uninitialized]
libvmaf>   304 |   return (__m256) ((__v8sf)__A * (__v8sf)__B);
libvmaf>       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
libvmaf> ../src/feature/common/convolution_avx.c: In function 'convolution_f32_avx_s_1d_sq':
libvmaf> ../src/feature/common/convolution_avx.c:1149:48: note: 'f4' was declared here
libvmaf>  1149 |                         __m256 f0, f1, f2, f3, f4, f5, f6, f7, f8;
libvmaf>       |                                                ^~
libvmaf> In function '_mm256_mul_ps',
libvmaf>     inlined from 'convolution_f32_avx_s_1d_v_xy_scanline' at ../src/feature/common/convolution_avx.c:2012:10,
libvmaf>     inlined from 'convolution_f32_avx_s_1d_xy' at ../src/feature/common/convolution_avx.c:2389:3:
libvmaf> /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avxintrin.h:304:10: warning: 'f4' may be used uninitialized [-Wmaybe-uninitialized]
libvmaf>   304 |   return (__m256) ((__v8sf)__A * (__v8sf)__B);
libvmaf>       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
libvmaf> ../src/feature/common/convolution_avx.c: In function 'convolution_f32_avx_s_1d_xy':
libvmaf> ../src/feature/common/convolution_avx.c:1932:48: note: 'f4' was declared here
libvmaf>  1932 |                         __m256 f0, f1, f2, f3, f4, f5, f6, f7, f8;
libvmaf>       |                                                ^~
libvmaf> [87/183] Compiling C object src/libx86_avx512.a.p/feature_x86_adm_avx512.c.o
libvmaf> [88/183] Compiling C object src/libx86_avx2.a.p/feature_x86_adm_avx2.c.o
libvmaf> [89/183] Compiling C++ object src/liblibsvm.a.p/svm.cpp.o
libvmaf> ../src/svm.cpp: In function 'decision_function svm_train_one(const svm_problem*, const svm_parameter*, double, double)':
libvmaf> ../src/svm.cpp:1676:13: warning: 'si.Solver::SolutionInfo::rho' may be used uninitialized [-Wmaybe-uninitialized]
libvmaf>  1676 |         info("obj = %f, rho = %f\n",si.obj,si.rho);
libvmaf>       |         ~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
libvmaf> ../src/svm.cpp:1656:30: note: 'si' declared here
libvmaf>  1656 |         Solver::SolutionInfo si;
libvmaf>       |                              ^~
libvmaf> ../src/svm.cpp:1676:13: warning: 'si.Solver::SolutionInfo::obj' may be used uninitialized [-Wmaybe-uninitialized]
libvmaf>  1676 |         info("obj = %f, rho = %f\n",si.obj,si.rho);
libvmaf>       |         ~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
libvmaf> ../src/svm.cpp:1656:30: note: 'si' declared here
libvmaf>  1656 |         Solver::SolutionInfo si;
libvmaf>       |                              ^~
libvmaf> ninja: build stopped: subcommand failed.
```
