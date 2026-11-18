From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] icm: 0.10.63 -> 0.11.5
Date: Wed, 18 Nov 2026 17:10:34 +0000
Message-ID: <590002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590002
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/rtk-ai/icm/releases/tag/icm-v0.11.5

Also sets `ORT_PREFER_DYNAMIC_LINK = "1"`. icm 0.11 uses ort-sys 2.0.0-rc.13, which links ONNX Runtime statically when `ORT_LIB_LOCATION` is set, unless `ORT_PREFER_DYNAMIC_LINK` is set. Without it the build fails (`ort-sys could not link to the ONNX Runtime build`), so the update bot (r-ryantm) could not update this package. handy, hieroglyphic and hyprwhspr-rs set the same variable.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Built with the test suite on x86_64-linux (this commit on top of nixos-unstable 1a08097fc1ed, where onnxruntime is in the binary cache).
  - [x] `versionCheckHook` passes (`icm --version` prints 0.11.5).
  - [x] Ran `nixpkgs-review` on this PR (`nixpkgs-review rev` on top of nixos-unstable 1a08097fc1ed: 1 package built: icm). See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/590002
base-commit: 97b8c2d8760a7a15fe2862711967e6607f0a51c2
