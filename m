From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isl{,_0_2{0,3,7}}, libffi{,Real,_3_3}, darwin.libffi: using `nixpkgs.hostPlatform.gcc.arch` as the value of config `--with-gcc-arch`
Date: Tue, 09 Jun 2026 21:51:34 +0000
Message-ID: <528642.c4664388621@nixpkgs.nixlore.dev>
In-Reply-To: <528642@nixpkgs.nixlore.dev>
References: <528642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528642#issuecomment-4664388621
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Um, in this case, `-march=${stdenv.targetPlatform.gcc.arch}` is always passed to `lib.getExe stdenv.cc.cc` even if `--with-gcc-arch=...` is not set.

Without 3168b1d724e3dbb4d30cf4a45dec1cff558bc866 there has `-mcpu=generic` and `-m{arch,tune}`
```
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I.. -I. -I../include -Iinclude -I../src -Wall -O3 -fomit-frame-pointer -fstrict-aliasing -ffast-math -mcpu=generic -fexceptions -c ../src/x86/ffi64.c 
HARDENING: disabled flags: pacret shadowstack strictflexarrays3 libcxxhardeningextensive glibcxxassertions nostrictaliasing fortify trivialautovarinit
HARDENING: Is active (not completely disabled with "all" flag)
HARDENING: enabling pic
HARDENING: enabling stackclashprotection
HARDENING: enabling fortify3
HARDENING: enabling libcxxhardeningfast
HARDENING: enabling format
HARDENING: enabling zerocallusedregs
HARDENING: enabling strictflexarrays1
HARDENING: enabling stackprotector
HARDENING: enabling strictoverflow
extra flags before to /nix/store/3fh40galyabfwpilhw2q32sbj1aqj64z-gcc-15.2.0/bin/gcc:
  -fPIC
  -fstack-clash-protection
  -O2
  -U_FORTIFY_SOURCE
  -D_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_FAST
  -Wformat
  -Wformat-security
  -Werror=format-security
  -fzero-call-used-regs=used-gpr
  -fstrict-flex-arrays=1
  -fstack-protector-strong
  --param
  ssp-buffer-size=4
  -fno-strict-overflow
  -fno-omit-frame-pointer
  -mno-omit-leaf-frame-pointer
  -march=skylake
  -mtune=skylake
original flags to /nix/store/3fh40galyabfwpilhw2q32sbj1aqj64z-gcc-15.2.0/bin/gcc:
  -DHAVE_CONFIG_H
  -I.
  -I..
  -I.
  -I../include
  -Iinclude
  -I../src
  -Wall
  -O3
  -fomit-frame-pointer
  -fstrict-aliasing
  -ffast-math
  -mcpu=generic
  -fexceptions
  -c
  ../src/x86/ffi64.c
extra flags after to /nix/store/3fh40galyabfwpilhw2q32sbj1aqj64z-gcc-15.2.0/bin/gcc:
  -U_FORTIFY_SOURCE
  -D_FORTIFY_SOURCE=3
  -B/nix/store/x1fiz40av7rqjg4d06v2y101hxw1njli-glibc-2.42-61/lib/
  -idirafter
  /nix/store/ar7d79046z95hc4fv5vw01rkd7p1lp2f-glibc-2.42-61-dev/include
  -idirafter
  /nix/store/3fh40galyabfwpilhw2q32sbj1aqj64z-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include-fixed
  -B/nix/store/zp367qairmc4sgn1ayd149690caz0k4g-gcc-15.2.0-lib/lib
  -frandom-seed=xzdlpgw65b
gcc: warning: '-mcpu=' is deprecated; use '-mtune=' or '-march=' instead
```
With that commit, there's `-mtune` and two occurs of `-march` with the same value but no `-mcpu`:
```
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I.. -I. -I../include -Iinclude -I../src -Wall -O3 -fomit-frame-pointer -fstrict-aliasing -ffast-math -march=skylake -fexceptions -c ../src/x86/ffi64.c 
HARDENING: disabled flags: pacret shadowstack strictflexarrays3 libcxxhardeningextensive glibcxxassertions nostrictaliasing fortify trivialautovarinit
HARDENING: Is active (not completely disabled with "all" flag)
HARDENING: enabling pic
HARDENING: enabling stackclashprotection
HARDENING: enabling fortify3
HARDENING: enabling libcxxhardeningfast
HARDENING: enabling format
HARDENING: enabling zerocallusedregs
HARDENING: enabling strictflexarrays1
HARDENING: enabling stackprotector
HARDENING: enabling strictoverflow
extra flags before to /nix/store/3fh40galyabfwpilhw2q32sbj1aqj64z-gcc-15.2.0/bin/gcc:
  -fPIC
  -fstack-clash-protection
  -O2
  -U_FORTIFY_SOURCE
  -D_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_FAST
  -Wformat
  -Wformat-security
  -Werror=format-security
  -fzero-call-used-regs=used-gpr
  -fstrict-flex-arrays=1
  -fstack-protector-strong
  --param
  ssp-buffer-size=4
  -fno-strict-overflow
  -fno-omit-frame-pointer
  -mno-omit-leaf-frame-pointer
  -march=skylake
  -mtune=skylake
original flags to /nix/store/3fh40galyabfwpilhw2q32sbj1aqj64z-gcc-15.2.0/bin/gcc:
  -DHAVE_CONFIG_H
  -I.
  -I..
  -I.
  -I../include
  -Iinclude
  -I../src
  -Wall
  -O3
  -fomit-frame-pointer
  -fstrict-aliasing
  -ffast-math
  -march=skylake
  -fexceptions
  -c
  ../src/x86/ffi64.c
extra flags after to /nix/store/3fh40galyabfwpilhw2q32sbj1aqj64z-gcc-15.2.0/bin/gcc:
  -U_FORTIFY_SOURCE
  -D_FORTIFY_SOURCE=3
  -B/nix/store/x1fiz40av7rqjg4d06v2y101hxw1njli-glibc-2.42-61/lib/
  -idirafter
  /nix/store/ar7d79046z95hc4fv5vw01rkd7p1lp2f-glibc-2.42-61-dev/include
  -idirafter
  /nix/store/3fh40galyabfwpilhw2q32sbj1aqj64z-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include-fixed
  -B/nix/store/zp367qairmc4sgn1ayd149690caz0k4g-gcc-15.2.0-lib/lib
  -frandom-seed=gg4yascqay
```

> So this PR is a pure no-op?

Yes, except for the `stdenv.cc.cc` is using the version (GCC 3.4 https://gcc.gnu.org/gcc-3.4/changes.html https://forums.gentoo.org/viewtopic.php?t=222477) before x86 option `-mcpu` get deprecated and targeting x86: https://stackoverflow.com/questions/42718572/gcc-mtune-vs-march-vs-mcpu
or is targeting arm arch where `generic` or `unknown` are not valid value: https://gcc.gnu.org/onlinedocs/gcc/ARM-Options.html#index-mcpu-2
> `-mcpu=generic-arch` is also permissible, and is equivalent to `-march=arch -mtune=generic-arch`. See `-mtune` for more information.
> `-mcpu=native` causes the compiler to auto-detect the CPU of the build computer. At present, this feature is only supported on GNU/Linux, and not all architectures are recognized. If the auto-detect is unsuccessful the option has no effect.
> `-mcpu=unset` causes the compiler to ignore any `-mcpu=…` options that appear earlier on the command line and behave as if the option was never passed. This is useful to avoid warnings about conflicting CPU and architecture options when the two produce different architecture specifications.

I'm not sure has x86 option `-mcpu` get deprecated in clang: https://discourse.llvm.org/t/when-to-use-mcpu-versus-march/47953, seems it will treat `-mcpu` as error when targeting x86: https://github.com/llvm/llvm-project/issues/64958#issuecomment-1692664985
