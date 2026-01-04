From: "emenel" <emenel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wineWowPackages.yabridge
Date: Sun, 04 Jan 2026 14:57:25 +0000
Message-ID: <476868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476868
X-GitHub-Login: emenel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

rebuild with yabridge

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/unstable/nixpkgs.wineWowPackages.yabridge.x86_64-linux

### Relevant log output

```console
error: builder for '/nix/store/a8jk60jmsvkcrrhp5pv98gyvkb6iz3pg-wine-wow-yabridge-9.21.drv' failed with exit code 2;
       last 25 log lines:
       >   -I/build/wine-9.21/include/msvcrt -D_UCRT -D__WINESRC__ -D__WINE_PE_BUILD -Wall \
       >   -fno-strict-aliasing -Wdeclaration-after-statement -Wempty-body -Wignored-qualifiers -Winit-self \
       >   -Wno-packed-not-aligned -Wshift-overflow=2 -Wstrict-prototypes -Wtype-limits \
       >   -Wunused-but-set-parameter -Wvla -Wwrite-strings -Wpointer-arith -Wlogical-op -Wabsolute-value \
       >   -Wenum-conversion -Wno-misleading-indentation -Wformat-overflow -Wnonnull -mcx16 -mcmodel=small \
       >   -gdwarf-4 -g -O2
       > In file included from /build/wine-9.21/programs/winhlp32/winhelp.h:40,
       >                  from /build/wine-9.21/programs/winhlp32/winhelp.c:36:
       > /build/wine-9.21/programs/winhlp32/macro.h:29:17: error: two or more data types in declaration specifiers
       >    29 |   BOOL          bool;
       >       |                 ^~~~
       > /build/wine-9.21/programs/winhlp32/macro.h:29:21: warning: declaration does not declare anything
       >    29 |   BOOL          bool;
       >       |                     ^
       > In file included from /build/wine-9.21/programs/winhlp32/winhelp.h:40,
       >                  from /build/wine-9.21/programs/winhlp32/hlpfile.c:32:
       > /build/wine-9.21/programs/winhlp32/macro.h:29:17: error: two or more data types in declaration specifiers
       >    29 |   BOOL          bool;
       >       |                 ^~~~
       > /build/wine-9.21/programs/winhlp32/macro.h:29:21: warning: declaration does not declare anything
       >    29 |   BOOL          bool;
       >       |                     ^
       > make: *** [Makefile:329918: programs/winhlp32/x86_64-windows/winhelp.o] Error 1
       > make: *** Waiting for unfinished jobs....
       > make: *** [Makefile:329809: programs/winhlp32/x86_64-windows/hlpfile.o] Error 1
       For full logs, run:
        nix log /nix/store/a8jk60jmsvkcrrhp5pv98gyvkb6iz3pg-wine-wow-yabridge-9.21.drv
```

### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/ri19g370fjy8qwsfvg0fh7p6ziqmda4l-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251229.346dd96`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/emenel/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/emenel/.config/guix/current/etc/xdg/nix/nix.conf:/home/emenel/.guix-home/profile/etc/xdg/nix/nix.conf:/home/emenel/.guix-profile/etc/xdg/nix/nix.conf:/home/emenel/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/emenel/.nix-profile/etc/xdg/nix/nix.conf:/home/emenel/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/emenel/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/emenel/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/azv639a070gjjjr2h0bld6kf30xxr65y-lix-2.94.0/share`
 - nixpkgs: `/nix/store/ri19g370fjy8qwsfvg0fh7p6ziqmda4l-source`

### Notify maintainers


@avnik @bendlas @jmc-figueira @kira-bruneau @7c6f434c @reckenrode 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/476868
