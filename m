From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Tue, 10 Mar 2026 19:01:01 +0000
Message-ID: <498612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done
### 1. New Packages (EGL & GBM)
* **`egl-wayland2` (init at 1.0.1)**: Added as an independent package (dmabuf-based EGL driver). While the 590 NVIDIA driver bundles it, this makes it available for eligible driver versions outside of it (e.g., 580). *(Note: The init commit was merged from #497342)*.
* **`egl-gbm` (init at 1.1.3) & `egl-x11` (init at 1.0.5)**: Packaged and initialized.

### 2. Package Maintenance & Fixes
* **Separated Proprietary Kernel Modules**: The `linuxPackages.nvidia-x11` kernel modules are now separated for better modularity.
* **`egl-wayland`**: Removed the X11 dependency as it is not needed for the build.
* **`eglexternalplatform`, `egl-wayland`, `egl-wayland2`**: Added update scripts (`passthru.updateScript`).
* **`egl-wayland` / `egl-wayland2`**: Made the library path absolute.

### 3. NixOS NVIDIA Module Improvements
* **Utilize Source-built ICD Libraries**: Changed the NVIDIA NixOS module to use ICD libraries built from source rather than relying on the pre-compiled bundled versions.
  * *Workaround included*: Added a specific workaround for driver versions below 595 to ensure compatibility (as originally discussed in https://github.com/NixOS/nixpkgs/pull/497342#issuecomment-4034876793.
* **Module Parameters via Modprobe**: Changed how NVIDIA module parameters are applied by writing them directly to modprobe configuration.
* **Driver Branch Selection (`hardware.nvidia.branch`)**: Introduced a new `hardware.nvidia.branch` option to select the NVIDIA driver branch more intuitively.
  * Users can now specify branches like `"production"`, `"new_feature"`, `"beta"`, `"stable"`, `"latest"`, `"bleeding_edge"`, `"legacy_580"`, or `"vulkan_beta"` directly.
  * This provides a clearer, declarative alternative to manually overriding `hardware.nvidia.package` (e.g., `config.boot.kernelPackages.nvidiaPackages.production`), though the `package` option remains available and will override `branch` if set.

## Checklist
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/498612
base-commit: cdbe95d9bef6ffd2fb2298913a9d243f49bc41cb
