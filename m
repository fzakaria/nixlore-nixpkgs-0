From: "drazere" <drazere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Updating Sunshine to Latest Stable Branch
Date: Tue, 16 Jun 2026 08:25:05 +0000
Message-ID: <532231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532231
X-GitHub-Login: drazere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Fix Sunshine 2026.516.143833 build failures by updating source hashes and adding missing build dependencies required by upstream.

Changes:

* Update `src.hash` for Sunshine v2026.516.143833
* Update `npmDepsHash`
* Add `shaderc` to `nativeBuildInputs` to provide `glslc` required for Vulkan shader compilation
* Add `pipewire` to `buildInputs` to satisfy `libpipewire-0.3` detection used by XDG Desktop Portal capture

Without these changes Sunshine fails to configure/build due to missing Vulkan shader compiler and PipeWire dependencies.

## Things done

* Built on platform:

  * [x] x86_64-linux
  * [ ] aarch64-linux
  * [ ] x86_64-darwin
  * [ ] aarch64-darwin

* Tested, as applicable:

  * [ ] NixOS tests.
  * [ ] Package tests at `passthru.tests`.
  * [ ] Tests in `lib/tests` or `pkgs/test` for functions and core functionality.

* [ ] Ran `nixpkgs-review` on this PR.

* [x] Tested basic functionality of binary files.

Tested with:

* `nix build .#sunshine`
* `nix run .#sunshine`

Verified:

* Sunshine starts successfully

* Web UI is available

* XDG Portal capture works

* VAAPI encoding is detected on Intel hardware

* Vulkan encoding is detected on AMD hardware

* Nixpkgs Release Notes

  * [ ] Package update: when the change is major or breaking.

* NixOS Release Notes

  * [ ] Module addition.
  * [ ] Module update.

* [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.

* [ ] Follows the automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/532231
base-commit: 5e8ae2614b01c6252c34fc522085a974ec13cb8c
