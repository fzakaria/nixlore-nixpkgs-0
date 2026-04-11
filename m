From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glfw3-minecraft: switch to LWJGL-CI/glfw
Date: Sat, 11 Apr 2026 15:29:34 +0000
Message-ID: <509002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509002
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting from MC 26.1 and later, Mojang’s published builds appear to be based on [lwjgl-ci/glfw](https://github.com/LWJGL-CI/glfw), which includes several patches that are not yet in upstream GLFW (for example, IME support).

If we keep using unpatched upstream GLFW, we may hit runtime errors like:
```
at org.lwjgl.system.Checks.check(Checks.java:188)
at org.lwjgl.glfw.GLFW.nglfwSetPreeditCallback(GLFW.java:1911)
at org.lwjgl.glfw.GLFW.glfwSetPreeditCallback(GLFW.java:1920)
at com.mojang.blaze3d.platform.InputConstants.setupKeyboardCallbacks(InputConstants.java:473)
at net.minecraft.client.KeyboardHandler.setup(KeyboardHandler.java:643)
at net.minecraft.client.Minecraft.<init>(Minecraft.java:561)
```
So I think we should switch back from that upstream baseline for compatibility with current Minecraft/LWJGL expectations.

Also, patch [0002](https://github.com/BoyOrigin/glfw-wayland/blob/main/patches/0002-Fix-duplicate-pointer-scroll-events.patch) is no longer necessary in the current fork:
- 0002 (Fix-duplicate-pointer-scroll-events): Wayland `pointer-scroll` handling has been refactored in the current code (pending/frame event path), so this old patch no longer applies and its original context is obsolete.

As for patch [0003](https://github.com/BoyOrigin/glfw-wayland/blob/main/patches/0003-Implement-glfwSetCursorPosWayland.patch), while the current upstream/LWJGL-CI Wayland cursor positioning implementation supersedes the old one in principle, the `pointer warp` [implementation](https://github.com/LWJGL-CI/glfw/commit/3dd05ab6d09405425177706da5fcba9756eafb2c) is only supported by 4 of the 18 compositors recorded on [wayland.app](https://wayland.app/protocols/pointer-warp-v1#compositor-support). Since we had previously been using BoyOrigin's 0003 implementation of `glfwSetCursorPosWayland` via `pointer constraints`, and that approach has [16/18 compositor coverage](https://wayland.app/protocols/pointer-constraints-unstable-v1#compositor-support), I patched and switched back to the `pointer constraints` implementation for compatibility reason. Thanks to @tildejustin for pointing this out.

References:
- https://github.com/BoyOrigin/glfw-wayland/issues/29
- https://minecraft.wiki/w/Java_Edition_26.1_Snapshot_8
- https://github.com/NixOS/nixpkgs/pull/508813

Tested 1.19.2 and 26.2-snapshot-2 with prismlauncher.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/509002
base-commit: cc5ccf9c45622a370db94174f49b736940c9b2d1
