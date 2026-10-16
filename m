From: "Kasifrasi" <Kasifrasi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] readest: update to 0.12.20, switch Linux builds to CEF and fix URI handling
Date: Fri, 16 Oct 2026 15:23:33 +0000
Message-ID: <574874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574874
X-GitHub-Login: Kasifrasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Readest to 0.12.20 and switch its Linux builds to upstream’s CEF backend using nixpkgs’ shared cef-binary.

Upstream has already completed this transition for its Linux packages:

- [#6074](https://github.com/readest/readest/pull/6074) switches official Linux builds to CEF.
- [#6083](https://github.com/readest/readest/pull/6083) switches upstream's own Nix package.
- [#6218](https://github.com/readest/readest/pull/6218) removes WebKitGTK-specific workarounds. Production code now assumes Linux uses Chromium for features such as canvas filters and local-file range reads.

The [Cargo.toml comments](https://github.com/readest/readest/blob/v0.12.16/apps/readest-app/src-tauri/Cargo.toml#L17-L22) confirm that “every Linux build that ships runs on CEF”; WebKitGTK remains only for the WebDriver test harness. Keeping WebKitGTK would increasingly require us to verify compatibility and potentially maintain our own patches.

This also resolves a Bluetooth TTS issue on my NixOS system: the WebKitGTK build played audio through the built-in speakers but produced no sound through Bluetooth headphones. Playback works with CEF.

Fixes OAuth URI handling through the installed Nix wrapper and removes the redundant standalone Turso JavaScript build.

Wayland sessions require XWayland. Supported platforms are `x86_64-linux` and `aarch64-linux`. Local Web Speech voices remain unavailable.

Validation: built and tested on `x86_64-linux`, confirming working Bluetooth TTS playback and OAuth authentication. Test system: NixOS unstable 26.11, Niri/Wayland, DankMaterialShell, PipeWire 1.6.9 and WirePlumber 0.5.18. `aarch64-linux` was evaluated only. Rust tests are enabled. Broader testing is still needed for this backend change.

Assisted by OpenAI Codex.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/574874
base-commit: e7850a06da2e41f6b8654117fb2e391b39f78bf8
