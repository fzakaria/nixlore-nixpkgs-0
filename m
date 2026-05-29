From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] nixos/nvidia: simplify udev rules, cleanup, refactor
Date: Fri, 29 May 2026 08:10:19 +0000
Message-ID: <525475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525475
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `sudo nvidia-smi -L` will load kernel modules and create device files, except the `nvidia-modeset` file.
```
❯ nvidia-smi -L
GPU 0: NVIDIA GeForce GTX 1650 Ti (UUID: GPU-dba9c788-0930-b476-97a6-3ab75f765397)

~ 
❯ nvidia-smi --version
NVIDIA-SMI version  : 595.71.05
NVML version        : 595.71
DRIVER version      : 595.71.05
CUDA Version        : 13.2

~ 
❯ lsmod | grep nvidia
nvidia_uvm           2461696  0
nvidia_drm            147456  3
nvidia_modeset       2187264  3 nvidia_drm
nvidia              16297984  39 nvidia_uvm,nvidia_modeset
drm_ttm_helper         20480  1 nvidia_drm
ecc                    49152  2 ecdh_generic,nvidia
video                  81920  3 asus_wmi,i915,nvidia_modeset

~ 
❯ ll /dev/nvidia*
crw-rw-rw- 195,254 root 29 5月  15:08 󰡯 /dev/nvidia-modeset
crw-rw-rw-   510,0 root 29 5月  15:08 󰡯 /dev/nvidia-uvm
crw-rw-rw-   510,1 root 29 5月  15:08 󰡯 /dev/nvidia-uvm-tools
crw-rw-rw-   195,0 root 29 5月  15:08 󰡯 /dev/nvidia0
crw-rw-rw- 195,255 root 29 5月  15:08 󰡯 /dev/nvidiactl

/dev/nvidia-caps:
cr-------- 237,1 root 29 5月  15:08 󰡯 nvidia-cap1
cr--r--r-- 237,2 root 29 5月  15:08 󰡯 nvidia-cap2
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/525475
base-commit: 04914f1baf5b4ffab6a1dc3032ff011305cd8a93
