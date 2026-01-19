From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ipu6, icamerasrc: update packages, fix platform-specific hal
Date: Mon, 19 Jan 2026 23:54:36 +0000
Message-ID: <481796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481796
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR updates the IPU6 camera stack to latest compatible upstream versions and fixes a regression where `icamerasrc-ipu6ep` and `icamerasrc-ipu6epmtl` GStreamer plugins were built with the wrong platform-specific `ipu6-camera-hal` variant, breaking Intel IPU6 camera support for Alder Lake, Raptor Lake, and Meteor Lake systems.

Tested on Lenovo X1 Yoga Gen 8 (ipu6ep), the webcam now works for me with this PR.

- **ipu6-camera-bins**: migrate same rev to tag (20250923_ov02e), most recent
- **ipu6-camera-hal**: migrate same rev to tag (20250923_ov02e), most recent
- **icamerasrc**: unstable-2024-09-29 -> unstable-2025-12-26 (20251226_1140_191_PTL_PV_IoT)
- **ipu6-drivers**: unstable-2025-09-16 -> unstable-2025-11-12 (20251104_0740_359)

When users configure their system with:
```nix
hardware.ipu6 = {
  enable = true;
  platform = "ipu6ep";  # or "ipu6epmtl"
};
```
The module correctly selects the platform-specific `icamerasrc` package based on the `platform` setting. However, all three variants (`icamerasrc-ipu6`, `icamerasrc-ipu6ep`, and `icamerasrc-ipu6epmtl`) were being built with the default `ipu6-camera-hal` (Tiger Lake), instead of their respective platform-specific HAL libraries.

- https://github.com/NixOS/nixpkgs/pull/225160 and https://github.com/NixOS/nixpkgs/pull/225292 initially added IPU6 support with correct implementation
- https://github.com/NixOS/nixpkgs/commit/6835a72af649f4b0720cc005d458ddf7234b9630 added Meteor Lake support, correctly implementing all three variants
- https://github.com/NixOS/nixpkgs/pull/455935 converted `gst_all_1` to use `lib.makeScope` for better package extensibility. During this refactoring, the `ipu6ep-camera-hal` and `ipu6epmtl-camera-hal` parameters were (accidentally) removed, breaking the platform-specific overrides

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/481796
base-commit: 6210fd9f19060062880196bd64cef4c32f888b31
