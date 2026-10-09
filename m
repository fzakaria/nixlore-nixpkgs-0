From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wordcraft: init at 0.5.0
Date: Fri, 09 Oct 2026 13:11:00 +0000
Message-ID: <572119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572119
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WordCraft is a word processor in the Microsoft Word mould, written in Rust with egui and wgpu. It opens and saves DOCX files. The package ships the `wordcraft` GUI and the `wordcraft-cli` command line tool.

Homepage: https://github.com/storytold/wordcraft

This is one of the ArtCraft apps. Seven of the others are already in review (photocraft #571418, lightcraft #571423, filmcraft #571426, vectorcraft #571429, effectcraft #571432, pdfcraft #571437, designcraft #571440), and this package follows the same layout. The libraries that winit and wgpu load with dlopen (Vulkan, Wayland, X11, xkbcommon) are added to the RUNPATH with patchelf. Unlike those PRs, it installs upstream's own desktop file, MIME definitions and hicolor icons from `packaging/linux` and `assets/app-icon`, and it runs the whole workspace test suite in the check phase.

The binary embeds OFL fonts and public domain / CC0 hyphenation data (see upstream ATTRIBUTION.md), so `meta.license` lists those next to the MIT OR Apache-2.0 code license.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

On x86_64-linux, 250 upstream tests pass in the check phase. `wordcraft` opens its window on Hyprland, and `wordcraft-cli --version` works. `nixpkgs-vet` passes.

This PR was drafted with Claude Code (claude-opus-5-5). I reviewed the change.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/572119
base-commit: 65bec6198184ee1eeacb61c0b08166bff54e8a1a
