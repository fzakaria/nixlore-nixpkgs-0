From: "Tenshock" <Tenshock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] nvbroadcast: init at 1.5.2
Date: Fri, 03 Jul 2026 14:44:36 +0000
Message-ID: <538136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538136
X-GitHub-Login: Tenshock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR is based on PR https://github.com/NixOS/nixpkgs/pull/545786, requested by @SuperSandro2000 

## Summary
Add `nvbroadcast`, a **Nixpkgs package** and **NixOS module** for [nvidia-broadcast-linux](https://github.com/Hkshoonya/nvidia-broadcast-linux), an AI-powered virtual camera and microphone application with background removal and noise cancellation.

## Packaging Notes

### Platform Support

`nvbroadcast` is currently limited to `x86_64-linux` because its required `mediapipe` dependency is only packaged for `x86_64-linux`.

>`nvbroadcast.meta.platforms` is dynamically linked to `python313Packages.mediapipe.meta.platforms`.

### CUDA and TensorRT installation

The package keeps **CUDA** and **TensorRT** out of the Nix closure. Building the full declarative CUDA/TensorRT stack can take _several hours_ locally, even on high-end CPUs, while these dependencies are only needed for optional acceleration modes. For that reason, the package keeps upstream's GUI-managed runtime installer available. It installs runtime wheels into a user-writable `XDG_DATA_HOME` path instead of the immutable Nix store.

### Helps through dependencies needs

The `nvbroadcast` GUI wrapper adds warning-only runtime checks for host-side requirements: NVIDIA driver, `v4l2loopback`, PipeWire, and PulseAudio-compatible audio. These checks do not block startup and can be skipped with `NVBROADCAST_SKIP_REQUIREMENTS_CHECK=1`.

`nvbroadcast-vcam` is left to upstream's own v4l2 diagnostics.

### Nix-Specific Patches

The package applies small patches needed for reliable Nix usage:

- model data is stored under XDG data paths
- child Python subprocesses inherit the packaged Python path
- GUI runtime dependency installation uses the packaged `pip --target` path
- an upstream startup crash on backends without `_MAX_INFER_HEIGHT` is avoided

### NixOS Module Defaults

The NixOS module adds `programs.nvbroadcast`. Enabling it installs the package and configures the host integrations needed by the application through three separate option groups.

#### PipeWire with PulseAudio compatibility
> Default: **enabled** ✅️

The module enables PipeWire with PulseAudio compatibility by default, because `nvbroadcast` uses PulseAudio-compatible audio routing for microphone processing. This can be disabled with:

```nix
programs.nvbroadcast.pipewire.enable = false;
```

#### `v4l2loopback` virtual camera setup
> Default: **enabled** ✅️

The module enables v4l2loopback by default so nvbroadcast-vcam can expose the processed camera as a virtual V4L2 device. The device setup can be disabled or customized with:

```nix
programs.nvbroadcast.v4l2loopback = {
  enable = false;
  videoNr = 10;
  cardLabel = "NV Broadcast";
};
```
  
#### NVIDIA integration
> Default: **disabled** ❌️

NVIDIA driver configuration is not enabled automatically, because NixOS requires users to choose driver-policy values that depend on their GPU and driver setup, especially hardware.nvidia.open = true or false.

Users who want the module to configure basic NVIDIA support can opt in with:

```nix
programs.nvbroadcast.nvidia.enable = true;
hardware.nvidia.open = true; # or false, depending on the GPU/driver setup
```

## Tests

A lightweight `passthru.tests.help` smoke test is included. It checks both executable help outputs, the startup crash patch, runtime installer behavior, and child-Python `mediapipe` import behavior. A lightweight NixOS test checks that the module installs both executables and that their help commands run.

## Things done
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/538136
base-commit: a5a084092ee9fc8453c13851c99cead68b10982a
