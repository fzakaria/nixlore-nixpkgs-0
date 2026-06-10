From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isl{,_0_2{0,3,7}}, libffi{,Real,_3_3}, darwin.libffi: using `nixpkgs.hostPlatform.gcc.arch` as the value of config `--with-gcc-arch`
Date: Wed, 10 Jun 2026 02:18:29 +0000
Message-ID: <528642.c4665855424@nixpkgs.nixlore.dev>
In-Reply-To: <528642@nixpkgs.nixlore.dev>
References: <528642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528642#issuecomment-4665855424
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building `pkgsLLVM.libffi` on commit bd0ff2d3eac24699c3664d5966b9ef36f388e2ca and cherry-picked 3168b1d724e3dbb4d30cf4a45dec1cff558bc866, there have both `-m{arch,tune}`, and no `-mcpu`:
```
libtool: compile:  x86_64-unknown-linux-gnu-clang -DHAVE_CONFIG_H -I. -I.. -I. -I../include -Iinclude -I../src -Wall -O3 -fexceptions -c ../src/raw_api.c 
HARDENING: disabled flags: pacret fortify3 shadowstack strictflexarrays3 libcxxhardeningextensive glibcxxassertions nostrictaliasing trivialautovarinit
HARDENING: Is active (not completely disabled with "all" flag)
HARDENING: enabling pic
HARDENING: enabling stackclashprotection
HARDENING: enabling libcxxhardeningfast
HARDENING: enabling format
HARDENING: enabling zerocallusedregs
HARDENING: enabling strictflexarrays1
HARDENING: enabling stackprotector
HARDENING: enabling fortify
HARDENING: enabling strictoverflow
extra flags before to /nix/store/hnbqw7xs2q2yim73r71aqg4lvqcasawd-clang-21.1.8/bin/clang:
  -fPIC
  -fstack-clash-protection
  -D_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_FAST
  -Wformat
  -Wformat-security
  -Werror=format-security
  -fzero-call-used-regs=used-gpr
  -fstrict-flex-arrays=1
  -fstack-protector-strong
  --param
  ssp-buffer-size=4
  -O2
  -U_FORTIFY_SOURCE
  -fwrapv
  -fno-omit-frame-pointer
  -mno-omit-leaf-frame-pointer
  -target
  x86_64-unknown-linux-gnu
  -march=skylake
  -mtune=skylake
original flags to /nix/store/hnbqw7xs2q2yim73r71aqg4lvqcasawd-clang-21.1.8/bin/clang:
  -DHAVE_CONFIG_H
  -I.
  -I..
  -I.
  -I../include
  -Iinclude
  -I../src
  -Wall
  -O3
  -fexceptions
  -c
  ../src/raw_api.c
extra flags after to /nix/store/hnbqw7xs2q2yim73r71aqg4lvqcasawd-clang-21.1.8/bin/clang:
  -U_FORTIFY_SOURCE
  -D_FORTIFY_SOURCE=2
  -B/nix/store/2ihfpv4xayqw33pmw3z0mr0nsvxqi4f4-glibc-x86_64-unknown-linux-gnu-2.42-61/lib/
  -idirafter
  /nix/store/dmanx51ncnpmj3ww8gkhw0sjj6vzz18f-glibc-x86_64-unknown-linux-gnu-2.42-61-dev/include
  -fmacro-prefix-map=/nix/store/dmanx51ncnpmj3ww8gkhw0sjj6vzz18f-glibc-x86_64-unknown-linux-gnu-2.42-61-dev/include=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-x86_64-unknown-linux-gnu-2.42-61-dev/include
  -B/nix/store/18mzqdz7dd6hxq0shvkn3r0jipnmwbp5-clang-21.1.8-lib/x86_64-unknown-linux-gnu/lib
  -nostdlibinc
  -resource-dir=/nix/store/fg36yv32d35pqsfwlq9xh9m0y32rafi5-x86_64-unknown-linux-gnu-clang-wrapper-21.1.8/resource-root
  -rtlib=compiler-rt
  -Wno-unused-command-line-argument
  -B/nix/store/lhmiqz2bcsn59d8d4y6arq7cyam1ws11-compiler-rt-libc-x86_64-unknown-linux-gnu-21.1.8/lib
  --unwindlib=libunwind
  -lunwind
  -frandom-seed=ill0asgghh
  -isystem
  /nix/store/cxvndpnypgmfh1rnyl9fnigpb9pfnzdh-libcxx-x86_64-unknown-linux-gnu-21.1.8-dev/include
  -fmacro-prefix-map=/nix/store/cxvndpnypgmfh1rnyl9fnigpb9pfnzdh-libcxx-x86_64-unknown-linux-gnu-21.1.8-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libcxx-x86_64-unknown-linux-gnu-21.1.8-dev
  -isystem
  /nix/store/fj062dda9lii5xzgdv1kx3ngavy8fv7w-compiler-rt-libc-x86_64-unknown-linux-gnu-21.1.8-dev/include
  -fmacro-prefix-map=/nix/store/fj062dda9lii5xzgdv1kx3ngavy8fv7w-compiler-rt-libc-x86_64-unknown-linux-gnu-21.1.8-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-compiler-rt-libc-x86_64-unknown-linux-gnu-21.1.8-dev
  -isystem
  /nix/store/zz0pzj8awn41w6bx7898ynj9yaqcmpr8-libunwind-x86_64-unknown-linux-gnu-21.1.8-dev/include
  -fmacro-prefix-map=/nix/store/zz0pzj8awn41w6bx7898ynj9yaqcmpr8-libunwind-x86_64-unknown-linux-gnu-21.1.8-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libunwind-x86_64-unknown-linux-gnu-21.1.8-dev
  -cxx-isystem
  /nix/store/cxvndpnypgmfh1rnyl9fnigpb9pfnzdh-libcxx-x86_64-unknown-linux-gnu-21.1.8-dev/include/c++/v1
  -fmacro-prefix-map=/nix/store/cxvndpnypgmfh1rnyl9fnigpb9pfnzdh-libcxx-x86_64-unknown-linux-gnu-21.1.8-dev/include/c++/v1=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libcxx-x86_64-unknown-linux-gnu-21.1.8-dev/include/c++/v1
```
