From: "mytagssma" <mytagssma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: scrcpy: 7-year-old SDL_RENDERER_SOFTWARE fallback patch causes invisible window on Wayland (niri)
Date: Wed, 04 Mar 2026 10:14:41 +0000
Message-ID: <496530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496530
X-GitHub-Login: mytagssma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ⚠️ Note: This issue was researched and written with AI assistance (Claude), 
> but the bug, reproduction steps, and fix have been personally verified on my system.

## Summary

A ~7-8 year old nixpkgs patch that forces SDL software renderer fallback in 
scrcpy causes an **invisible window on strict Wayland compositors like niri**. 
Removing the patch fixes the issue — modern NixOS Mesa auto-detects OpenGL 
correctly without it.

## Describe the bug

The nixpkgs scrcpy package includes a `postPatch` that modifies `display.c` to 
allow `SDL_RENDERER_SOFTWARE` as a fallback when `SDL_RENDERER_ACCELERATED` 
is unavailable. While this prevented crashes in some environments 7-8 years ago 
when it was introduced, it now causes scrcpy to silently use the software 
renderer on systems where OpenGL libraries exist and work correctly.

The software renderer creates a window via `wl_shm` shared memory buffers, 
which strict Wayland compositors like **niri** do not present correctly — 
resulting in an invisible window that nonetheless receives video, audio, 
and input events correctly (confirmed via `scrcpy -V verbose`).

## Steps to reproduce

1. NixOS with niri as Wayland compositor
2. Run `scrcpy` — window never appears
3. Run `scrcpy -V verbose` — confirms full connectivity:
```
   INFO: Renderer: software
   INFO: Texture: 360x800
   VERBOSE: input: touch [id=mouse] hover-move ...
   VERBOSE: [Audio] Buffering: ...
```
4. Run `scrcpy --render-driver=opengl` — works perfectly

## Root cause

The `postPatch` forces SDL software renderer fallback. On modern NixOS with 
Mesa, OpenGL/EGL is fully functional — `/run/opengl-driver/lib/` contains all 
necessary libraries (`libEGL_mesa.so`, `libGLX_mesa.so`, etc.).

Removing the patch entirely causes scrcpy to correctly auto-detect and use 
hardware acceleration with no issues.

## Proposed fix

Simply remove the `postPatch` — it is no longer needed. Modern NixOS Mesa 
drivers handle OpenGL correctly and scrcpy auto-detects hardware acceleration 
without it.

## Workaround ( corrected )
```bash
scrcpy  --render-driver=opengl
```


## System info

- system: `x86_64-linux`
- host os: `Linux 6.12.69, NixOS, 25.11 (Xantusia), 25.11.20260211.6c5e707`
- nix version: `2.31.2`
- scrcpy: `3.3.4`
- compositor: niri
- device: Realme RMX3868 (Android 16)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/496530
