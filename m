From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotcut: fixed for darwin
Date: Sat, 04 Apr 2026 01:50:00 +0000
Message-ID: <506214.c4185977975@nixpkgs.nixlore.dev>
In-Reply-To: <506214@nixpkgs.nixlore.dev>
References: <506214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506214#issuecomment-4185977975
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compile failure. Specifically was getting:
```
rch path entry '
/nix/var/nix/profiles/per-user/root/channels
' does not exist, ignoring
error:
  builder for '
/nix/store/f1vndi3q4xf8kxs8s16fpqbr5j2s9s6w-libdrm-2.4.131.drv
' failed with exit code 1;        last 23 log lines:        > Running phase: unpackPhase        > unpacking source archive /nix/store/348gxnxn3gabc5sg0p8cvambvjxd7waz-libdrm-2.4.131.tar.xz        > source root is libdrm-2.4.131        > setting SOURCE_DATE_EPOCH to timestamp 1765487854 of file "libdrm-2.4.131/xf86drmSL.c"        > Running phase: patchPhase        > Running phase: updateAutotoolsGnuConfigScriptsPhase        > Running phase: configurePhase        > mesonConfigurePhase flags: --prefix=/nix/store/k8i48wrjpl8vcicvwpr7m95cjygld9c5-libdrm-2.4.131 --libdir=/nix/store/k8i48wrjpl8vcicvwpr7m95cjygld9c5-libdrm-2.4.131/lib --libexecdir=/nix/store/k8i48wrjpl8vcicvwpr7m95cjygld9c5-libdrm-2.4.131/libexec --bindir=/nix/store/4bpagfc3a0kkfdid9pzwpb6w7wsp2n9w-libdrm-2.4.131-bin/bin --sbindir=/nix/store/4bpagfc3a0kkfdid9pzwpb6w7wsp2n9w-libdrm-2.4.131-bin/sbin --includedir=/nix/store/s1jaafk8pflx0zdjmgijl8xr87khyj0f-libdrm-2.4.131-dev/include --mandir=/nix/store/4bpagfc3a0kkfdid9pzwpb6w7wsp2n9w-libdrm-2.4.131-bin/share/man --infodir=/nix/store/4bpagfc3a0kkfdid9pzwpb6w7wsp2n9w-libdrm-2.4.131-bin/share/info --localedir=/nix/store/k8i48wrjpl8vcicvwpr7m95cjygld9c5-libdrm-2.4.131/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain -Dinstall-test-programs=true -Dcairo-tests=disabled -Dintel=disabled -Domap=disabled -Dvalgrind=disabled -Dtegra=disabled -Detnaviv=disabled        >
The Meson build system
         > Version: 1.10.1        > Source dir:
/nix/var/nix/b/4dvn67kprcv992clna1cwms4lr/libdrm-2.4.131
         > Build dir:
/nix/var/nix/b/4dvn67kprcv992clna1cwms4lr/libdrm-2.4.131/build
         > Build type:
native build
         > Project name:
libdrm
         > Project version:
2.4.131
         > C compiler for the host machine:
clang
  (clang 21.1.8 "clang version 21.1.8")        > C linker for the host machine:
clang
  ld64 954.16        > Host machine cpu family:
aarch64
         > Host machine cpu:
aarch64
         >        > meson.build:38:2:
ERROR:
  Problem encountered: unsupported OS: darwin        >        > A full log can be found at
/nix/var/nix/b/4dvn67kprcv992clna1cwms4lr/libdrm-2.4.131/build/meson-logs/meson-log.txt
         For full logs, run:
nix log /nix/store/f1vndi3q4xf8kxs8s16fpqbr5j2s9s6w-libdrm-2.4.131.drv
error:
1
  dependencies of derivation '
/nix/store/8av8bakb5drmhqw16d708qcw85jbv9ly-qtwayland-6.10.2.drv
' failed to build
warning:
error:
  unable to
download
  '
```
(Sorry for the formatting, Ghostty is having weird copying issues)

I will fix the build flags :) Don't know if this is a shotcut issue, but when testing, when I "create a project" I get:
https://github.com/user-attachments/assets/0c936c6d-b437-4c95-a61b-a8589d516153

Have you seen this before? Will test on a provided binary tomorrow.

▰▰▰▰▰
Miles Wirth 🙃

> From: nick-linux8 ***@***.***>
> Sent: 03 April 2026 16:25
> To: NixOS/nixpkgs ***@***.***>
> Cc: Miles Wirht ***@***.***>, Author ***@***.***>
> Subject: Re: [NixOS/nixpkgs] shotcut: fixed for darwin (PR #506214)

>nick-linux8 left a comment (NixOS/nixpkgs#506214)
>
>What build/runtime behavior were you observing on macOS prior to this PR? Was it a compile failure or did it build but crash immediately on launch?
>
>I built and tested on x86_64-linux, build succeeds cleanly, patch applies without issues, and the wrapper correctly sets `FREI0R_PATH`, `LADSPA_PATH`, and `LD_LIBRARY_PATH` to valid store paths. Application functions as expected, Linux functionality is unaffected by these changes.
>
>One thing worth a look: `FREI0R_PATH` and `LADSPA_PATH` are set unconditionally in `preFixup` for both platforms, but the mlt override explicitly disables JACKRACK because LADSPA doesn't exist on macOS. Those env vars pointing at non-functional paths on darwin probably won't cause crashes but it's inconsistent. Consider gating them with `lib.optionalString stdenv.hostPlatform.isLinux` the same way `LD_LIBRARY_PATH` is.
>
>--
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/506214#issuecomment-4185593889
>You are receiving this because you authored the thread.
>
>Message ID: ***@***.***>
