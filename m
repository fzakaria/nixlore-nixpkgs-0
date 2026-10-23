From: "Popax21" <Popax21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] buildFHSEnv: bind /etc/egl to fix EGL on NVIDIA systems
Date: Fri, 23 Oct 2026 20:41:13 +0000
Message-ID: <578041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578041
X-GitHub-Login: Popax21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Revert #462052 in favor of a more generic fix in `buildFHSEnv`.
By binding `/etc/egl` into FHS sandboxes, `libEGL_nvidia.so` can find its platform definition files, without which it would bail, with Mesa's LLVMpipe fallback usually being selected instead.
This fixes EGL / OpenGL-on-Wayland for FHS-wrapped apps on NVIDIA systems more broadly.

The motivating reason for this change is Steam / `steam-run`; currently, native-Wayland games will fall back to LLVMpipe / software rendering, resulting in significant performance drops.
After this change, such games now work properly.
Note however that this affects all FHS-wrapped applications (see the original #372135 report); as such I have opted for a generic fix ([as was already mentioned in a comment on the original report](https://github.com/NixOS/nixpkgs/issues/372135#issuecomment-3536951838)).

To reproduce, compare `eglinfo -B -p wayland` vs `steam-run eglinfo -B -p wayland` (pull in commands via `nix shell nixpkgs#steam-run-free nixpkgs#mesa-demos`):
- before the change:
```
$ eglinfo -B -p wayland
Wayland platform:
EGL API version: 1.5
EGL vendor string: NVIDIA
EGL version string: 1.5
EGL client APIs: OpenGL_ES OpenGL
OpenGL core profile vendor: NVIDIA Corporation
OpenGL core profile renderer: NVIDIA GeForce RTX 2070 SUPER/PCIe/SSE2
OpenGL core profile version: 4.6.0 NVIDIA 595.104.02
OpenGL core profile shading language version: 4.60 NVIDIA
OpenGL compatibility profile vendor: NVIDIA Corporation
OpenGL compatibility profile renderer: NVIDIA GeForce RTX 2070 SUPER/PCIe/SSE2
OpenGL compatibility profile version: 4.6.0 NVIDIA 595.104.02
OpenGL compatibility profile shading language version: 4.60 NVIDIA
OpenGL ES profile vendor: NVIDIA Corporation
OpenGL ES profile renderer: NVIDIA GeForce RTX 2070 SUPER/PCIe/SSE2
OpenGL ES profile version: OpenGL ES 3.2 NVIDIA 595.104.02
OpenGL ES profile shading language version: OpenGL ES GLSL ES 3.20

$ steam-run eglinfo -B -p wayland
Wayland platform:
MESA-EGL: warning: pci id for fd 4: 10de:1e84, driver (null)
pci id for fd 5: 10de:1e84, driver (null)
pci id for fd 6: 10de:1e84, driver (null)
MESA-EGL: warning: egl: failed to create dri2 screen
pci id for fd 5: 10de:1e84, driver (null)
pci id for fd 6: 10de:1e84, driver (null)
MESA-EGL: warning: egl: failed to create dri2 screen
EGL API version: 1.5
EGL vendor string: Mesa Project
EGL version string: 1.5
EGL client APIs: OpenGL OpenGL_ES 
OpenGL core profile vendor: Mesa
OpenGL core profile renderer: llvmpipe (LLVM 21.1.8, 256 bits)
OpenGL core profile version: 4.6 (Core Profile) Mesa 26.2.5
OpenGL core profile shading language version: 4.60
OpenGL compatibility profile vendor: Mesa
OpenGL compatibility profile renderer: llvmpipe (LLVM 21.1.8, 256 bits)
OpenGL compatibility profile version: 4.6 (Compatibility Profile) Mesa 26.2.5
OpenGL compatibility profile shading language version: 4.60
OpenGL ES profile vendor: Mesa
OpenGL ES profile renderer: llvmpipe (LLVM 21.1.8, 256 bits)
OpenGL ES profile version: OpenGL ES 3.2 Mesa 26.2.5
OpenGL ES profile shading language version: OpenGL ES GLSL ES 3.20
```
- after the change, the `steam-run` output matches the native host output (i.e. HW acceleration works now)

Sidenote: currently, 32 bit Wayland apps will encounter a similar issue and fall back to SW rendering on NVIDIA, no matter whether run in a FHS or not (reproduce with `nix shell nixpkgs#pkgsi686Linux.mesa-demos -c eglinfo -B -p wayland`).
This is because NixOS rewrites the otherwise arch-agnostic EGL platform definition files to refer directly to an arch-specific `.so` file, and only the 64 bit files from `/run/opengl-driver` are linked into `/etc/egl` (and the 32 bit ones from `/run/opengl-driver-32` remain unused).
Some first tests with `export __EGL_EXTERNAL_PLATFORM_CONFIG_DIRS=/run/opengl-driver/share/egl/egl_external_platform.d/:/run/opengl-driver-32/share/egl/egl_external_platform.d/` seem to suggest that simply merging the two directories should fix the issue; however, I have left this out of this initial PR for now to keep the two issues separate.

Preemptively targeting this PR at `staging` since this invalidates every FHS-wrapped derivation, and as such might cause a mass rebuild.

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578041
base-commit: 572b524360bb1bb996d85af3ed669d7db74ea12e
