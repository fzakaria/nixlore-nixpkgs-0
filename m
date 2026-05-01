From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine{64, Wow}Packages.*: add aarch64 support
Date: Fri, 01 May 2026 23:04:10 +0000
Message-ID: <515625.c4362067131@nixpkgs.nixlore.dev>
In-Reply-To: <515625@nixpkgs.nixlore.dev>
References: <515625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515625#issuecomment-4362067131
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 515625`
Commit: `91040c64de9beaf1d732f36277fee4c02bfad0a0`

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- wine64Packages.staging
- wine64Packages.stagingFull

  :white_check_mark: 7 packages built:

- wine64 (wine64Packages.full, wine64Packages.stableFull)
- wine64Packages.base (wine64Packages.stable)
- wine64Packages.minimal
- wine64Packages.unstable
- wine64Packages.unstableFull
- wine64Packages.wayland
- wine64Packages.waylandFull

---

Error logs: `aarch64-linux`

wine64Packages.staging
<pre>aarch64-w64-mingw32-clang -c -o dlls/ddraw/aarch64-windows/light.o dlls/ddraw/light.c -Idlls/ddraw -Iinclude -Iinclude/msvcrt -D_UCRT \
  -D__WINESRC__ -D__WINE_PE_BUILD -Wall -target aarch64-windows -fuse-ld=lld --no-default-config \
  -fno-strict-aliasing -Wempty-body -Wignored-qualifiers -Winit-self \
  -Wno-microsoft-enum-forward-reference -Wtype-limits -Wunused-but-set-parameter -Wvla \
  -Wwrite-strings -Wpointer-arith -ffunction-sections -ffp-exception-behavior=maytrap -gdwarf-4 \
  -Wdeclaration-after-statement -Wstrict-prototypes -Wabsolute-value -fasync-exceptions \
  -g -O2
aarch64-w64-mingw32-clang -c -o dlls/ddraw/aarch64-windows/main.o dlls/ddraw/main.c -Idlls/ddraw -Iinclude -Iinclude/msvcrt -D_UCRT \
  -D__WINESRC__ -D__WINE_PE_BUILD -Wall -target aarch64-windows -fuse-ld=lld --no-default-config \
  -fno-strict-aliasing -Wempty-body -Wignored-qualifiers -Winit-self \
  -Wno-microsoft-enum-forward-reference -Wtype-limits -Wunused-but-set-parameter -Wvla \
  -Wwrite-strings -Wpointer-arith -ffunction-sections -ffp-exception-behavior=maytrap -gdwarf-4 \
  -Wdeclaration-after-statement -Wstrict-prototypes -Wabsolute-value -fasync-exceptions \
  -g -O2
dlls/dcomp/tests/dcomp.c:56:2: error: &quot;Unsupported architecture&quot;
   56 | #error &quot;Unsupported architecture&quot;
      |  ^
1 error generated.
make: *** [Makefile:51304: dlls/dcomp/tests/aarch64-windows/dcomp.o] Error 1
make: *** Waiting for unfinished jobs....</pre>

wine64Packages.stagingFull
<pre>  --no-default-config -fno-strict-aliasing -Wempty-body -Wignored-qualifiers -Winit-self \
  -Wno-microsoft-enum-forward-reference -Wtype-limits -Wunused-but-set-parameter -Wvla \
  -Wwrite-strings -Wpointer-arith -ffunction-sections -ffp-exception-behavior=maytrap -gdwarf-4 \
  -Wdeclaration-after-statement -Wstrict-prototypes -Wabsolute-value -fasync-exceptions \
  -g -O2
aarch64-w64-mingw32-clang -c -o dlls/dinput/tests/aarch64-windows/joystick8.o dlls/dinput/tests/joystick8.c -Idlls/dinput/tests -Iinclude -Iinclude/msvcrt \
  -D_MSVCR_VER=0 -D__WINESRC__ -D__WINE_PE_BUILD -Wall -target aarch64-windows -fuse-ld=lld \
  --no-default-config -fno-strict-aliasing -Wempty-body -Wignored-qualifiers -Winit-self \
  -Wno-microsoft-enum-forward-reference -Wtype-limits -Wunused-but-set-parameter -Wvla \
  -Wwrite-strings -Wpointer-arith -ffunction-sections -ffp-exception-behavior=maytrap -gdwarf-4 \
  -Wdeclaration-after-statement -Wstrict-prototypes -Wabsolute-value -fasync-exceptions \
  -g -O2
dlls/dcomp/tests/dcomp.c:56:2: error: &quot;Unsupported architecture&quot;
   56 | #error &quot;Unsupported architecture&quot;
      |  ^
tools/winebuild/winebuild -w --implib -o dlls/dinput8/aarch64-windows/libdinput8.a --cc-cmd=&quot;aarch64-w64-mingw32-clang&quot; -b aarch64-windows \
  --export dlls/dinput8/dinput8.spec dlls/dinput8/aarch64-windows/data_formats.o
1 error generated.
make: *** [Makefile:51304: dlls/dcomp/tests/aarch64-windows/dcomp.o] Error 1
make: *** Waiting for unfinished jobs....</pre>
