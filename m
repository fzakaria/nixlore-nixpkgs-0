From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isl{,_0_2{0,3,7}}, libffi{,Real,_3_3}, darwin.libffi: using `nixpkgs.hostPlatform.gcc.arch` as the value of config `--with-gcc-arch`
Date: Tue, 09 Jun 2026 23:01:50 +0000
Message-ID: <528642.c4664875081@nixpkgs.nixlore.dev>
In-Reply-To: <528642@nixpkgs.nixlore.dev>
References: <528642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528642#issuecomment-4664875081
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building `pkgsCross.aarch64-multiplatform.libffi` on commit bd0ff2d3eac24699c3664d5966b9ef36f388e2ca of branch `nixos-26.05` will have both `-march=armv8-a` and `-mcpu=generic` but no `-mtune`:
```
libtool: compile:  aarch64-unknown-linux-gnu-gcc -DHAVE_CONFIG_H -I. -I.. -I. -I../include -Iinclude -I../src -Wall -O3 -fomit-frame-pointer -fstrict-aliasing -ffast-math -mcpu=generic -fexceptions -c ../src/raw_api.c 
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
extra flags before to /nix/store/vq9ly81i9ni76qg5wiggdcgsdib72sb3-aarch64-unknown-linux-gnu-gcc-15.2.0/bin/aarch64-unknown-linux-gnu-gcc:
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
  -march=armv8-a
original flags to /nix/store/vq9ly81i9ni76qg5wiggdcgsdib72sb3-aarch64-unknown-linux-gnu-gcc-15.2.0/bin/aarch64-unknown-linux-gnu-gcc:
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
  ../src/raw_api.c
extra flags after to /nix/store/vq9ly81i9ni76qg5wiggdcgsdib72sb3-aarch64-unknown-linux-gnu-gcc-15.2.0/bin/aarch64-unknown-linux-gnu-gcc:
  -U_FORTIFY_SOURCE
  -D_FORTIFY_SOURCE=3
  -B/nix/store/2vajc2c5z6bqkh1w9108m8980994p8m1-glibc-aarch64-unknown-linux-gnu-2.42-61/lib/
  -idirafter
  /nix/store/py1yf4pin7z442dwmx8bysr1zh7f61bn-glibc-aarch64-unknown-linux-gnu-2.42-61-dev/include
  -idirafter
  /nix/store/vq9ly81i9ni76qg5wiggdcgsdib72sb3-aarch64-unknown-linux-gnu-gcc-15.2.0/lib/gcc/aarch64-unknown-linux-gnu/15.2.0/include-fixed
  -B/nix/store/f9p01kfzhimxv6byfvzqnkdfyxnd2spy-aarch64-unknown-linux-gnu-gcc-15.2.0-lib/aarch64-unknown-linux-gnu/lib
  -frandom-seed=a2h29rsx80
```
https://gcc.gnu.org/onlinedocs/gcc/ARM-Options.html#index-mcpu-2
> Where this option is used in conjunction with `-march` or `-mtune`, those options take precedence over the appropriate part of this option.

After cherry-picked 3168b1d724e3dbb4d30cf4a45dec1cff558bc866, `-mcpu=generic` get replaced by `-march=armv8-a`, but still not setting `-mtune`:
```
libtool: compile:  aarch64-unknown-linux-gnu-gcc -DHAVE_CONFIG_H -I. -I.. -I. -I../include -Iinclude -I../src -Wall -O3 -fomit-frame-pointer -fstrict-aliasing -ffast-math -march=armv8-a -fexceptions -c ../src/raw_api.c 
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
extra flags before to /nix/store/vq9ly81i9ni76qg5wiggdcgsdib72sb3-aarch64-unknown-linux-gnu-gcc-15.2.0/bin/aarch64-unknown-linux-gnu-gcc:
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
  -march=armv8-a
original flags to /nix/store/vq9ly81i9ni76qg5wiggdcgsdib72sb3-aarch64-unknown-linux-gnu-gcc-15.2.0/bin/aarch64-unknown-linux-gnu-gcc:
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
  -march=armv8-a
  -fexceptions
  -c
  ../src/raw_api.c
extra flags after to /nix/store/vq9ly81i9ni76qg5wiggdcgsdib72sb3-aarch64-unknown-linux-gnu-gcc-15.2.0/bin/aarch64-unknown-linux-gnu-gcc:
  -U_FORTIFY_SOURCE
  -D_FORTIFY_SOURCE=3
  -B/nix/store/2vajc2c5z6bqkh1w9108m8980994p8m1-glibc-aarch64-unknown-linux-gnu-2.42-61/lib/
  -idirafter
  /nix/store/py1yf4pin7z442dwmx8bysr1zh7f61bn-glibc-aarch64-unknown-linux-gnu-2.42-61-dev/include
  -idirafter
  /nix/store/vq9ly81i9ni76qg5wiggdcgsdib72sb3-aarch64-unknown-linux-gnu-gcc-15.2.0/lib/gcc/aarch64-unknown-linux-gnu/15.2.0/include-fixed
  -B/nix/store/f9p01kfzhimxv6byfvzqnkdfyxnd2spy-aarch64-unknown-linux-gnu-gcc-15.2.0-lib/aarch64-unknown-linux-gnu/lib
  -frandom-seed=ndcbi41m58
```
