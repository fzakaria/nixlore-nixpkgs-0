From: "stfl" <stfl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: citrix_workspace: wfica segfaults at startup on Wayland (Mesa selects the Wayland EGL platform)
Date: Thu, 09 Jul 2026 20:38:07 +0000
Message-ID: <540102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540102
X-GitHub-Login: stfl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On a Wayland session, `wfica` (the ICA session engine of `citrix-workspace`) segfaults **at startup, before any server connection**, so every published-desktop/app launch dies at the loading screen. Citrix's own crash reporter (`lurdump`) then loops on `SIGABRT`, which presents as a hung "loading" window.

The faulting thread's backtrace (from `coredumpctl`) is unambiguous:

```
#0  __pthread_mutex_lock                              (libc)
#1  wl_proxy_create_wrapper                           (libwayland-client.so.0)
#2  dri2_initialize_wayland                           (libEGL_mesa.so.0)
#3  dri2_initialize                                   (libEGL_mesa.so.0)
#4  eglInitialize                                     (libEGL_mesa.so.0)
#5  EglWindow::load_egl()                             (wfica)
#6  EglWindow::check_gl_profile()                     (wfica)
#7  ctxgl::CtxGlContext::CheckOpenGLProfile()         (wfica)
#8  GetOpenGLFlagAndSendTelemetry                     (wfica)
#9  OldMain / PlatAppMain / AppMain / main            (wfica)
```

**Root cause:** `wfica` is an X11 application (it runs under XWayland). At startup it probes the OpenGL profile via `eglInitialize`. Because `WAYLAND_DISPLAY` is set, Mesa's EGL loader auto-selects the **Wayland** platform (`dri2_initialize_wayland`) and is handed a display that is not a valid `wl_display`, so it dereferences a bad mutex in `wl_proxy_create_wrapper` and crashes. Forcing the EGL loader to the X11 platform avoids the Wayland code path entirely; XWayland still provides fully GPU-accelerated OpenGL.

This is the well-known EGL-on-Wayland `wl_proxy_create_wrapper` invalid-`wl_display` crash class (cf. Mozilla bug 1656415, NVIDIA/egl-wayland#27, various Qt reports), newly surfaced in Citrix by the client-side OpenGL-profile probe.

### Steps To Reproduce

1. A Wayland session (reproduced on Hyprland; Mesa on AMD) with `WAYLAND_DISPLAY` set and XWayland available.
2. `citrix_workspace` installed (the currently packaged **26.04.0.105**, GCC-11 tech-preview / webkitgtk-4.1 / libsoup-3).
3. Launch a published desktop/app via a `.ica` file (`application/x-ica` → `wfica`).
4. `wfica` dies with `SIGSEGV`; `coredumpctl info wfica` shows the backtrace above.

### Notes / scope

- Citrix's client-side OpenGL support was introduced upstream around **2408** ("added OpenGL library that improves graphics usage within an HDX session"), so the crashing startup probe is present in all packaged versions since — not specific to 26.04.
- It does **not** reproduce on every Wayland/Mesa system (it depends on the GPU/driver and how Mesa resolves the default EGL platform); several Hyprland/Mesa users don't hit it. But where it does hit, nixpkgs currently wraps the client binaries with **no EGL/Wayland mitigation**, so there's no in-package escape.

### Workaround

Force the X11 path in the client's environment:

```sh
EGL_PLATFORM=x11 GDK_BACKEND=x11 wfica …
```

(equivalently, unset `WAYLAND_DISPLAY` for the process). Verified on Hyprland/Mesa/AMD by baking `--set EGL_PLATFORM x11 --set GDK_BACKEND x11` into the wrapper — the session then connects normally with GPU-accelerated graphics.

A PR wiring `--set-default EGL_PLATFORM x11` / `--set-default GDK_BACKEND x11` into the package wrappers follows.

### Notify maintainers

cc @michaeladler

### Metadata

- affected attr: `citrix_workspace` / `citrix-workspace` (`pkgs/by-name/ci/citrix-workspace/package.nix`), version 26.04.0.105
- session: Wayland (XWayland present), Mesa EGL, AMD GPU

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540102
