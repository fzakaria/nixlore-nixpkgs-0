From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: Fix libffi error in cross-compiler build
Date: Thu, 19 Mar 2026 22:03:51 +0000
Message-ID: <501439.c4093582805@nixpkgs.nixlore.dev>
In-Reply-To: <501439@nixpkgs.nixlore.dev>
References: <501439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501439#issuecomment-4093582805
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the build failure in `pkgsCross.riscv64.buildPackages.ghc` that this fixes:

```
Command line: _build/stageBoot/bin/riscv64-unknown-linux-gnu-hsc2hs --cc=gcc --ld=gcc -I/nix/store/a3lw5sln1q8899nr9yp0qldd2349j3lg-gmp-with-cxx-riscv64-unknown-linux-gnu-6.3.0-dev/include --cflag=-I_build/stage0/libraries/ghci/build --cflag=-I/nix/store/77digc4i0ny4i31cwns7zpirak96np5r-libffi-riscv64-unknown-linux-gnu-3.5.2-dev/include --cflag=-I/nix/store/77digc4i0ny4i31cwns7zpirak96np5r-libffi-riscv64-unknown-linux-gnu-3.5.2-dev/include --cflag=-I/build/ghc-9.10.3-source/libraries/directory --cflag=-I/build/ghc-9.10.3-source/_build/stage0/libraries/directory/build --cflag=-I/build/ghc-9.10.3-source/libraries/unix/include --cflag=-I/build/ghc-9.10.3-source/_build/stage0/libraries/unix/build/include --cflag=-I/build/ghc-9.10.3-source/libraries/time/lib/include --cflag=-I/build/ghc-9.10.3-source/_build/stage0/libraries/time/build/lib/include --cflag=-I/build/ghc-9.10.3-source/libraries/containers/containers/include --cflag=-I/build/ghc-9.10.3-source/_build/stage0/libraries/containers/containers/build/include --cflag=-I/build/ghc-9.10.3-source/libraries/bytestring/include --cflag=-I/build/ghc-9.10.3-source/_build/stage0/libraries/bytestring/build/include --cflag=-I/nix/store/svkzykss0hww0g5s4x1j80m14a2n8583-ghc-binary-9.8.4/lib/ghc-9.8.4/lib/x86_64-linux-ghc-9.8.4/base-4.19.2.0-9f38/include --cflag=-I/nix/store/svkzykss0hww0g5s4x1j80m14a2n8583-ghc-binary-9.8.4/lib/ghc-9.8.4/lib/x86_64-linux-ghc-9.8.4/ghc-bignum-1.3-cecb/include --cflag=-I/nix/store/svkzykss0hww0g5s4x1j80m14a2n8583-ghc-binary-9.8.4/lib/ghc-9.8.4/lib/x86_64-linux-ghc-9.8.4/rts-1.0.2/include --cflag=-Wall --cflag=-Werror=unused-but-set-variable --cflag=-Wno-error=inline --cflag=-include --cflag=_build/stage0/libraries/ghci/build/autogen/cabal_macros.h --lflag=-Wl,--no-as-needed --cflag=-Dx86_64_HOST_ARCH=1 --cflag=-Dlinux_HOST_OS=1 --cflag=-D__GLASGOW_HASKELL__=908 --template=/build/ghc-9.10.3-source/_build/stageBoot/lib/template-hsc.h libraries/ghci/GHCi/FFI.hsc -o _build/stage0/libraries/ghci/build/GHCi/FFI.hs
===> Command failed with error code: 1
compiling _build/stage0/libraries/ghci/build/GHCi/FFI_hsc_make.c failed (exit code 1)
rsp file was: "_build/stage0/libraries/ghci/build/GHCi/hsc2hscall18939-0.rsp"
command was: gcc -c _build/stage0/libraries/ghci/build/GHCi/FFI_hsc_make.c -o _build/stage0/libraries/ghci/build/GHCi/FFI_hsc_make.o -I/nix/store/a3lw5sln1q8899nr9yp0qldd2349j3lg-gmp-with-cxx-riscv64-unknown-linux-gnu-6.3.0-dev/include -I_build/stage0/libraries/ghci/build -I/nix/store/77digc4i0ny4i31cwns7zpirak96np5r-libffi-riscv64-unknown-linux-gnu-3.5.2-dev/include -I/nix/store/77digc4i0ny4i31cwns7zpirak96np5r-libffi-riscv64-unknown-linux-gnu-3.5.2-dev/include -I/build/ghc-9.10.3-source/libraries/directory -I/build/ghc-9.10.3-source/_build/stage0/libraries/directory/build -I/build/ghc-9.10.3-source/libraries/unix/include -I/build/ghc-9.10.3-source/_build/stage0/libraries/unix/build/include -I/build/ghc-9.10.3-source/libraries/time/lib/include -I/build/ghc-9.10.3-source/_build/stage0/libraries/time/build/lib/include -I/build/ghc-9.10.3-source/libraries/containers/containers/include -I/build/ghc-9.10.3-source/_build/stage0/libraries/containers/containers/build/include -I/build/ghc-9.10.3-source/libraries/bytestring/include -I/build/ghc-9.10.3-source/_build/stage0/libraries/bytestring/build/include -I/nix/store/svkzykss0hww0g5s4x1j80m14a2n8583-ghc-binary-9.8.4/lib/ghc-9.8.4/lib/x86_64-linux-ghc-9.8.4/base-4.19.2.0-9f38/include -I/nix/store/svkzykss0hww0g5s4x1j80m14a2n8583-ghc-binary-9.8.4/lib/ghc-9.8.4/lib/x86_64-linux-ghc-9.8.4/ghc-bignum-1.3-cecb/include -I/nix/store/svkzykss0hww0g5s4x1j80m14a2n8583-ghc-binary-9.8.4/lib/ghc-9.8.4/lib/x86_64-linux-ghc-9.8.4/rts-1.0.2/include -Wall -Werror=unused-but-set-variable -Wno-error=inline -include _build/stage0/libraries/ghci/build/autogen/cabal_macros.h -Dx86_64_HOST_ARCH=1 -Dlinux_HOST_OS=1 -D__GLASGOW_HASKELL__=908
error: In file included from /nix/store/77digc4i0ny4i31cwns7zpirak96np5r-libffi-riscv64-unknown-linux-gnu-3.5.2-dev/include/ffi.h:84,
                 from FFI.hsc:33:
/nix/store/77digc4i0ny4i31cwns7zpirak96np5r-libffi-riscv64-unknown-linux-gnu-3.5.2-dev/include/ffitarget.h:36:2: error: #error "libffi was configured for a RISC-V target but this does not appear to be a RISC-V compiler."
   36 | #error "libffi was configured for a RISC-V target but this does not appear to be a RISC-V compiler."
      |  ^~~~~

Command failed
Build failed.

```
