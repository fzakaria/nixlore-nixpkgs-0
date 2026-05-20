From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] casacore,casacpp: fix build on darwin
Date: Wed, 20 May 2026 06:28:58 +0000
Message-ID: <522111.c4495254411@nixpkgs.nixlore.dev>
In-Reply-To: <522111@nixpkgs.nixlore.dev>
References: <522111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522111#issuecomment-4495254411
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok I tested this patch on clang on linux and it seems to work

The patch fixes this issue, but there are other issues occurring on darwin:
```
casacpp-aarch64-darwin> Undefined symbols for architecture arm64:
casacpp-aarch64-darwin>   "_dgetrf_", referenced from:
casacpp-aarch64-darwin>       void casacore::invert<double>(casacore::Matrix<double>&, double&, casacore::Matrix<double> const&) in NewMultiTermFT.cc.o
casacpp-aarch64-darwin>   "_dgetri_", referenced from:
casacpp-aarch64-darwin>       void casacore::invert<double>(casacore::Matrix<double>&, double&, casacore::Matrix<double> const&) in NewMultiTermFT.cc.o
casacpp-aarch64-darwin>   "_dposv_", referenced from:
casacpp-aarch64-darwin>       casa::UVMod::solveGradHess(bool const&) in UVMod.cc.o
casacpp-aarch64-darwin>   "_dpotri_", referenced from:
casacpp-aarch64-darwin>       casa::UVMod::solveGradHess(bool const&) in UVMod.cc.o
casacpp-aarch64-darwin> ld: symbol(s) not found for architecture arm64
casacpp-aarch64-darwin> clang++: error: linker command failed with exit code 1 (use -v to see invocation)
```
I suspect this is because `blas` and `lapack` are not explicitly included in `buildInputs`. I’m trying to build with them now.
