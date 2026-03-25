From: "Ezjfc" <Ezjfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] animdustry: init at 1.2-unstable-2025-09-18
Date: Wed, 25 Mar 2026 16:39:42 +0000
Message-ID: <436806.c4128081449@nixpkgs.nixlore.dev>
In-Reply-To: <436806@nixpkgs.nixlore.dev>
References: <436806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436806#issuecomment-4128081449
X-GitHub-Login: Ezjfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, this change includes `mesa` with `wrapProgram` and adds the `__GLX_VENDOR_LIBRARY_NAME` environment variable to resolve the following GLFW initialisation crash on systems where the GLVND OpenGL dispatch layer cannot automatically select a suitable GLX vendor:

```
Initialized GLFW v3.4.0
glfwcore.nim(214)        :anonymous
Error: unhandled exception: Error initializing GLFW: GLX: No GLXFBConfigs returned (error code: 65542) [Exception]
```

On systems using GLVND, the correct vendor library must be selected explicitly when it cannot be inferred from the environment.

### Major Changes

I brought back `wrapProgram` on top of the current `autoPatchelfHook`, the reason is that:
`autoPatchelfHook` resolves ELF `DT_NEEDED` (link-time) shared library references, which correctly handles `libGL.so.1` (the GLVND stub, from `buildInputs`) and `libpulse.so` (via `runtimeDependencies`, since PulseAudio is typically `dlopen`'d lazily rather than declared as a hard link-time dependency). However, it has no mechanism to influence which GLX vendor GLVND selects at runtime.

`makeBinaryWrapper` is therefore also needed to:
1. Add `mesa` into `LD_LIBRARY_PATH` so Mesa's vendor library is locatable by GLVND at runtime.
2. Set `__GLX_VENDOR_LIBRARY_NAME=mesa` to explicitly select Mesa as the GLX vendor, bypassing any system-level GLVND configuration that may be absent or incorrect on non-NixOS systems.

### Expected Results

##### Original submission (before this change)

- **NixOS:** Assumed to work where NixOS hardware modules (e.g. `hardware.opengl` / `hardware.graphics`) correctly provision OpenGL drivers system-wide, giving GLFW valid `GLXFBConfigs` without any extra `LD_LIBRARY_PATH` hints.
- **Non-NixOS Linux:** Assumed to break, since OpenGL drivers are managed by the host OS rather than Nix. The Nix-built binary's `RPATH` points into the Nix store, which does not contain the host's driver libraries, leaving GLVND unable to locate a valid GLX vendor.
- **macOS:** Assumed to work where Animdustry should not use GLFW.

##### This change, tested on:

- x86_64 Arch Linux, discrete AMD GPU (AMDGPU / radeonsi Mesa driver)
- x86_64 NixOS 26.05 Yarara *(according to my `fastfetch`. Note that the test is done on `nixos-unstable`)*, Intel integrated GPU (iris Mesa driver)

##### Not yet tested on:

*Feedback from users applicable to this section would be appreciated.*

- NVIDIA with open-source drivers (`nvidia-open`)
- NVIDIA with proprietary drivers: note that NVIDIA's proprietary stack does not use Mesa, so `__GLX_VENDOR_LIBRARY_NAME=mesa` may not behave correctly there. This may need a follow-up.
- Non-x86_64 architectures

### Minor Changes
- **Data type correction:** `desktopItems` should have an array type, the output of `makeDesktopItem` was incorrectly passed before wrapping in a list.
- **Version naming:** The version string was based on Animdustry's commit date. Since `fau` is updated more frequently, it may be worth basing the version name on `fau`'s commit date instead to avoid potential version collisions when updating `fau` for this package in the future.
