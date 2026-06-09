From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isl{,_0_2{0,3,7}}, libffi{,Real,_3_3}, darwin.libffi: using `nixpkgs.hostPlatform.gcc.arch` as the value of config `--with-gcc-arch`
Date: Tue, 09 Jun 2026 20:41:08 +0000
Message-ID: <528642.c4663827300@nixpkgs.nixlore.dev>
In-Reply-To: <528642@nixpkgs.nixlore.dev>
References: <528642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528642#issuecomment-4663827300
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I reused the one you wrote and built it on my machine:

```nix
let
  pkg = "libffi";
  nixpkgs = import ./default.nix {
    localSystem = {
      gcc = rec {
        arch = "skylake";
        tune = arch;
      };
      system = "x86_64-linux";
    };
    overlays = [
      (final: prev: {
        ${pkg} = prev.${pkg}.overrideAttrs (prev: {
          preConfigure = ''
            export NIX_DEBUG=1
          '';
          postBuild = ''
            exit 1
          '';
          nativeBuildInputs = (prev.nativeBuildInputs or [ ]) ++ [ final.breakpointHook ];
        });
      })
    ];
  };
in
nixpkgs.pkgs.${pkg}
```

but I do see `-march=skylake` in extra flags:

```
/nix/store/c4j03hfmlbj1yrj5hlx8wnq8f4baxyvk-bash-5.3p9/bin/bash ./libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I..  -I. -I../include -Iinclude -I../src   -Wall  -O3 -fomit-frame-point
er -fstrict-aliasing -ffast-math -mcpu=generic -fexceptions -c -o src/x86/ffi64.lo ../src/x86/ffi64.c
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
  -DX86_64
  -DGENERATE_LIBFFI_MAP
  -E
  -x
  assembler-with-cpp
  -o
  libffi.map
  ../libffi.map.in
extra flags after to /nix/store/3fh40galyabfwpilhw2q32sbj1aqj64z-gcc-15.2.0/bin/gcc:
  -U_FORTIFY_SOURCE
  -D_FORTIFY_SOURCE=3
  -B/nix/store/x1fiz40av7rqjg4d06v2y101hxw1njli-glibc-2.42-61/lib/
  -idirafter
  /nix/store/ar7d79046z95hc4fv5vw01rkd7p1lp2f-glibc-2.42-61-dev/include
  -idirafter
  /nix/store/3fh40galyabfwpilhw2q32sbj1aqj64z-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include-fixed
  -B/nix/store/zp367qairmc4sgn1ayd149690caz0k4g-gcc-15.2.0-lib/lib
  -frandom-seed=y0cjl2i1v8
```

So I cannot reproduce the issue. May I have the output of `nix-shell -p nix-info --run "nix-info -m"` on your machine? Mine is

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.11, NixOS, 26.11 (Zokor), 26.11.20260606.a799d3e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/wz6pw7bm0qmj0j6n8i2craddlhj662l5-source`
