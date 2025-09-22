From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_110{,-bin}: 1.10.9 -> 1.10.10
Date: Mon, 22 Sep 2025 14:14:16 +0000
Message-ID: <443877.c3319300337@nixpkgs.nixlore.dev>
In-Reply-To: <443877@nixpkgs.nixlore.dev>
References: <443877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443877#issuecomment-3319300337
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `julia_110` builds for me on x86_64-linux though?

I'm trying to investigate if it has something to do with the number of cores used for the compilation.
One of the failing runs I had contained the following:

```
julia> [ 66%] Building C object CMakeFiles/CCOLAMD.dir/Source/ccolamd_l.c.o
julia> checking link.h usability... -- Performing Test CXX_SUPPORTS_FFUNCTION_SECTIONS - Success
julia> -- Performing Test C_SUPPORTS_FDATA_SECTIONS
julia> [ 35%] Built target test_suite_bignum.generated
julia> warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
julia> yes
julia> checking link.h presence... getarch_2nd.c: In function 'main':
julia> getarch_2nd.c:22:35: error: 'SGEMM_DEFAULT_UNROLL_M' undeclared (first use in this function); did you mean 'SBGEMM_DEFAULT_UNROLL_M'?
julia>    22 |     printf("SGEMM_UNROLL_M=%d\n", SGEMM_DEFAULT_UNROLL_M);
julia>       |                                   ^~~~~~~~~~~~~~~~~~~~~~
julia>       |                                   SBGEMM_DEFAULT_UNROLL_M
julia> getarch_2nd.c:22:35: note: each undeclared identifier is reported only once for each function it appears in
julia> getarch_2nd.c:23:35: error: 'SGEMM_DEFAULT_UNROLL_N' undeclared (first use in this function); did you mean 'SBGEMM_DEFAULT_UNROLL_N'?
julia>    23 |     printf("SGEMM_UNROLL_N=%d\n", SGEMM_DEFAULT_UNROLL_N);
julia>       |                                   ^~~~~~~~~~~~~~~~~~~~~~
julia>       |                                   SBGEMM_DEFAULT_UNROLL_N
julia> getarch_2nd.c:24:35: error: 'DGEMM_DEFAULT_UNROLL_M' undeclared (first use in this function); did you mean 'XGEMM_DEFAULT_UNROLL_M'?
julia>    24 |     printf("DGEMM_UNROLL_M=%d\n", DGEMM_DEFAULT_UNROLL_M);
julia>       |                                   ^~~~~~~~~~~~~~~~~~~~~~
julia>       |                                   XGEMM_DEFAULT_UNROLL_M
julia> getarch_2nd.c:25:35: error: 'DGEMM_DEFAULT_UNROLL_N' undeclared (first use in this function); did you mean 'XGEMM_DEFAULT_UNROLL_N'?
julia>    25 |     printf("DGEMM_UNROLL_N=%d\n", DGEMM_DEFAULT_UNROLL_N);
julia>       |                                   ^~~~~~~~~~~~~~~~~~~~~~
julia>       |                                   XGEMM_DEFAULT_UNROLL_N
julia> getarch_2nd.c:29:35: error: 'CGEMM_DEFAULT_UNROLL_M' undeclared (first use in this function); did you mean 'XGEMM_DEFAULT_UNROLL_M'?
julia>    29 |     printf("CGEMM_UNROLL_M=%d\n", CGEMM_DEFAULT_UNROLL_M);
julia>       |                                   ^~~~~~~~~~~~~~~~~~~~~~
julia>       |                                   XGEMM_DEFAULT_UNROLL_M
julia> getarch_2nd.c:30:35: error: 'CGEMM_DEFAULT_UNROLL_N' undeclared (first use in this function); did you mean 'XGEMM_DEFAULT_UNROLL_N'?
julia>    30 |     printf("CGEMM_UNROLL_N=%d\n", CGEMM_DEFAULT_UNROLL_N);
julia>       |                                   ^~~~~~~~~~~~~~~~~~~~~~
julia>       |                                   XGEMM_DEFAULT_UNROLL_N
julia> getarch_2nd.c:31:35: error: 'ZGEMM_DEFAULT_UNROLL_M' undeclared (first use in this function); did you mean 'XGEMM_DEFAULT_UNROLL_M'?
julia>    31 |     printf("ZGEMM_UNROLL_M=%d\n", ZGEMM_DEFAULT_UNROLL_M);
julia>       |                                   ^~~~~~~~~~~~~~~~~~~~~~
julia>       |                                   XGEMM_DEFAULT_UNROLL_M
julia> getarch_2nd.c:32:35: error: 'ZGEMM_DEFAULT_UNROLL_N' undeclared (first use in this function); did you mean 'XGEMM_DEFAULT_UNROLL_N'?
julia>    32 |     printf("ZGEMM_UNROLL_N=%d\n", ZGEMM_DEFAULT_UNROLL_N);
julia>       |                                   ^~~~~~~~~~~~~~~~~~~~~~
julia>       |                                   XGEMM_DEFAULT_UNROLL_N
julia> getarch_2nd.c:79:50: error: 'SGEMM_DEFAULT_Q' undeclared (first use in this function); did you mean 'SBGEMM_DEFAULT_Q'?
julia>    79 |     printf("#define SLOCAL_BUFFER_SIZE\t%ld\n", (SGEMM_DEFAULT_Q * SGEMM_DEFAULT_UNROLL_N * 4 * 1 *  sizeof(float)));
```
