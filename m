From: "hellodword" <hellodword@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] virtualbox: fix Vulkan loader lookup in VBoxDxVk
Date: Mon, 26 Oct 2026 06:29:56 +0000
Message-ID: <579100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579100
X-GitHub-Login: hellodword
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VBoxDxVk.so dynamically loads libvulkan.so or libvulkan.so.1, but its RUNPATH does not include vulkan-loader. DXVK initialization can therefore segfault when the loader is unavailable through other search paths, affecting consumers such as VBoxHeadless. Add vulkan-loader to VBoxDxVk.so's runtime search path in postFixup, after automatic RPATH shrinking. Skip this step for builds without VBoxDxVk.so.

reproduce steps:
```shell
VBoxManage createvm --name vbox-vulkan-repro --ostype Windows10_64 --register

VBoxManage modifyvm vbox-vulkan-repro  --memory 1024 --vram 128 --graphicscontroller vboxsvga --accelerate-3d on

VBOX_RELEASE_LOG='all=~0' VBOX_RELEASE_LOG_FLAGS='unbuffered flush' VBOX_RELEASE_LOG_DEST='stderr' VBoxHeadless --startvm vbox-vulkan-repro --vrde off
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/579100
base-commit: e82e6e6c470d1076617f2b1e47b5b111ca401c9d
