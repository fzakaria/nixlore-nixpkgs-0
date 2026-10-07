From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] voxtype: 1.0.1 -> 1.1.0
Date: Wed, 07 Oct 2026 11:47:56 +0000
Message-ID: <571285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571285
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/peteonrails/voxtype/releases/tag/v1.1.0

1.1.0 pins `openvino-genai` to a git fork in `[patch.crates-io]`. That fork's `openvino-sys` crate has a submodule with a symlink loop, and `fetchCargoVendor` recurses on it until the path is too long, so the vendor step fails. The fork is only needed by the new `openvino-whisper` feature, which this package does not build, so `cargoPatches` drops the override and resolves the four `openvino-*` crates from crates.io (same 0.11.0 version). The patch can go once intel/openvino-rs#196 is released.

Man pages are now installed (they were missing from the 1.0.1 output).

Tested on x86_64-linux with `voxtype-vulkan` (Radeon RX 6800, RADV), by hand:

- `voxtype transcribe` on a 30 s Spanish recording: correct text.
- Stopped my 1.0.1 user service, ran `voxtype daemon` from this build and dictated with `voxtype record`: the text was typed into the focused window.

The daemon logs the same OSD errors as 1.0.1 (#533080); this PR does not touch that.

`voxtype` and `voxtype-onnx` build and start; `voxtype-hip` not tested.

I used Claude Code (claude-opus-5-5) to find the cause of the vendoring failure, write the patch and this description; I reviewed the diff and did the testing above myself.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571285
base-commit: f811c4ba4157f25a957392aefcaae812ebdac707
