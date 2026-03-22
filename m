From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xquartz fails to build on aarch64-darwin: quartz-wm hits Quickdraw Picture typedef collision
Date: Sun, 22 Mar 2026 05:26:15 +0000
Message-ID: <502110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502110
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

`xquartz` fails to build on `aarch64-darwin` at `NixOS/nixpkgs@bcc4a9d9533c033d806a46b37dc444f9b0da49dd` because `quartz-wm-1.3.2` hits a typedef collision between Xrender's `Picture` type and QuickDraw's `Picture` type from Apple SDK headers.

## Reproduction

```sh
nix build --impure --no-link --print-build-logs \
  --expr 'let pkgs = import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/bcc4a9d9533c033d806a46b37dc444f9b0da49dd.tar.gz") { system = "aarch64-darwin"; }; in pkgs.xquartz'
```

## Actual result

Build fails while compiling `quartz-wm`:

```text
/nix/store/in25zi0q9sspb41jqjmjfdwsr3m4j9mg-xorgproto-2025.1/include/X11/extensions/render.h:31:14: error: typedef redefinition with different types ('XID' (aka 'unsigned long') vs 'struct Picture')
   31 | typedef XID             Picture;
      |                         ^
/nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/.../Quickdraw.h:191:41: note: previous definition is here
  191 | typedef struct Picture                  Picture;
      |                                         ^
```

That prevents `xquartz-21.1.21` from building.

## Expected result

`xquartz` should build successfully on `aarch64-darwin`.

## Environment

- nixpkgs revision: `bcc4a9d9533c033d806a46b37dc444f9b0da49dd`
- system: `aarch64-darwin`
- macOS: `26.3` (`25D125`)
- Nix: `2.31.3`

## Suspected cause

`src/quartz-wm.h` includes `dock-support.h`, which pulls in `ApplicationServices/ApplicationServices.h`. On current Apple SDKs that exposes QuickDraw's `Picture` typedef. Later, `x-input.m` includes `Xrandr.h` -> `Xrender.h`, which defines `Picture` again as an X11 type.

## Verified workaround

I verified locally that this `postPatch` lets `quartz-wm` and then `xquartz` build successfully:

```nix
quartz-wm = prev.quartz-wm.overrideAttrs (old: {
  postPatch = (old.postPatch or "") + ''
    replacement=$'#define Picture QD_Picture\n#include "dock-support.h"\n#undef Picture'
    substituteInPlace src/quartz-wm.h \
      --replace-fail '#include "dock-support.h"' "$replacement"
  '';
});
```

That changes the include site in `src/quartz-wm.h` from:

```c
#include "dock-support.h"
```

to:

```c
#define Picture QD_Picture
#include "dock-support.h"
#undef Picture
```

This keeps the QuickDraw rename scoped to the `dock-support.h` include and avoids interfering with the later Xrender headers.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/502110
