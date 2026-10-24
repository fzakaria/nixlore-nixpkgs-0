From: "shikanime" <shikanime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] nixos/amd-npu: init
Date: Sat, 24 Oct 2026 20:31:48 +0000
Message-ID: <578489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578489
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Description of Changes

Adds `hardware.cpu.amd.npu`, a minimal hardware module mirroring `hardware.cpu.intel.npu` (nixos/modules/hardware/cpu/intel-npu.nix) for the AMD Ryzen AI NPU (XDNA) found on Ryzen AI processors (Strix Point, Strix Halo, Krackan Point):

- loads the in-kernel `amdxdna` driver (mainline since 6.14; guarded by an assertion, no out-of-tree module needed)
- installs the combined XRT + XDNA plugin userspace, so `xrt-smi`/`xbutil` and XRT-based runtimes see the NPU
- a udev rule granting the `video` group read/write access to `/dev/accel*`
- unlimited `memlock` for the `@video` group (XRT DMA buffer allocation)

Stacked on #513841 (`xrt` + `fastflowlm`): the head branch carries that PR's commits, so the diff currently includes them. Once #513841 lands, this PR will be rebased onto `master` and the diff reduces to the three module files.

Verification: `nix eval` on an eval-config with `hardware.cpu.amd.npu.enable = true` shows `xrt-amdxdna` in `environment.systemPackages`, `amdxdna` in `boot.kernelModules`, and the udev rule set; forcing `system.build.toplevel` with `linuxPackages_6_6` aborts with the kernel-6.14 assertion message, and with the default kernel passes it. Runtime behavior mirrors the module of the same name in community flakes (noamsto/nix-amd-ai), in daily use on Ryzen AI hardware.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] via eval (`eval-config.nix` module evaluation).
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions or "core" functionality.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] Tested basic functionality of the module via eval (no NPU hardware in CI; the identical wiring runs in production on Strix Halo nodes).
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://nixpkgs.manual.determination.cloud/development/testing/package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[NixOS Release Notes]: https://nixos.org/manual/nixpkgs/unstable/#sec-release-nixos

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578489
base-commit: 21aafd93cde90f6466f7ea39b888cf08d640f462
