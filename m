From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/beszel.agent: fix GPU monitoring, expose SKIP_GPU and GPU_COLLECTOR
Date: Wed, 08 Apr 2026 22:23:38 +0000
Message-ID: <508090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508090
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `PrivateDevices=true` the agent gets a private `/dev` and cannot reach `/dev/nvidia*` or `/dev/dri/*`, so GPU monitoring silently fails unless `smartmon` happens to be enabled.

This exposes the upstream `SKIP_GPU` and `GPU_COLLECTOR` variables and uses the selected collectors to decide how far the sandbox is opened:

- `PrivateDevices` is only disabled when a selected collector needs device nodes, and those nodes are listed in `DeviceAllow`, so `/dev` stays an allow-list. Hosts without a GPU keep the sandbox they have today.
- `PrivateUsers` is only disabled for collectors needing capabilities (`intel_gpu_top` needs `CAP_PERFMON` and `perf_event_open`), since those are void on the host inside a user namespace. `nvidia-smi` keeps it.
- `GPU_COLLECTOR` defaults from `services.xserver.videoDrivers` as before and still accepts the comma-separated string form. The collector packages are added to the service path, none when `SKIP_GPU` is set.
- amdgpu now defaults to `amd_sysfs` and intel to `intel_sysfs` (new in beszel 0.20.0). Both read sysfs directly and need neither a package nor `/dev` access. `rocm-smi` is deprecated upstream and `intel_gpu_top` is not used on the xe driver.
- With the same machinery, zfs monitoring (#566007) now only gets `/dev/zfs` through `DeviceAllow` instead of disabling `PrivateDevices`, like `syncoid`. `PrivateUsers` still has to be disabled for zfs, as the zfs commands fail inside a user namespace since zfs 2.2.

The NixOS test checks the generated units for the different collectors and for zfs, as the VM has no GPU.

Tested on an NVIDIA machine; AMD and Intel are only covered by evaluation.

Resolves #507976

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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/508090
base-commit: d4e00cc559c325edc7f8ec7947dd81ef2761c3c4
