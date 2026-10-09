From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gridcraft: init at 0.7.0
Date: Fri, 09 Oct 2026 13:11:04 +0000
Message-ID: <572121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572121
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GridCraft is a spreadsheet app in the Microsoft Excel mould, written in Rust with egui and wgpu. It works with XLSX, CSV and TSV files. The package ships the `gridcraft` GUI and the `gridcraft-cli` command line tool.

Homepage: https://github.com/storytold/gridcraft

This is one of the ArtCraft apps. Seven of the others are already in review (photocraft #571418, lightcraft #571423, filmcraft #571426, vectorcraft #571429, effectcraft #571432, pdfcraft #571437, designcraft #571440), and this package follows the same layout. The libraries that winit, wgpu and rfd load with dlopen (Vulkan, Wayland, X11, xkbcommon, and libdbus for the file dialogs) are added to the RUNPATH with patchelf. Like photocraft, it builds the desktop entry with `makeDesktopItem`, using the values from upstream's desktop file in `packaging/linux`, and copies the hicolor icons from `assets/app-icon`. On darwin, `desktopToDarwinBundle` turns that desktop entry and the icons into `Applications/GridCraft.app`. Unlike those PRs, it also installs upstream's MIME definitions and runs the whole workspace test suite in the check phase.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

nixpkgs-review-gha built the package and ran the check phase on x86_64-linux, aarch64-linux and aarch64-darwin (`sandbox = relaxed`). On x86_64-linux, 1599 upstream tests pass, and 1 timing-sensitive test is ignored upstream. `versionCheckHook` runs `gridcraft --version`. `nixpkgs-vet` passes.

Two tests need help on darwin:

- `gridcraft-mcp` binds a loopback TCP socket, so the package sets `__darwinAllowLocalNetworking`.
- `mac_menu_appkit` starts a real `NSApplication`, and AppKit aborts in the build sandbox ("required built-in appearance SystemAppearance not found"). The package removes that test on darwin.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/572121
base-commit: 19b81e26b103fcb8dab43adf4351b1e5bba83a67
