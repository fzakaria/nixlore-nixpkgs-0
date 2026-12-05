From: "rezadoz" <rezadoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] photocraft: init at 0.23.1
Date: Sat, 05 Dec 2026 01:28:22 +0000
Message-ID: <597750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597750
X-GitHub-Login: rezadoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **maintainers: add rezadoz**
- **photocraft: init at 0.23.1**
- **photocraft: format**
Adds PhotoCraft, an open-source native image editor (Rust/egui) with layered
PSD support: https://github.com/storytold/photocraft

Built from the v0.23.1 tag. Notes for reviewers:
- `cargoHash` vendors the git dependencies (craft-libs, egui and winit forks).
- Three egui `[patch]` entries (`egui_demo_lib`, `egui_inspection`,
  `egui_system_font_provider`) are unused (`[[patch.unused]]` in Cargo.lock), so
  they aren't vendored and the offline build fails. `postPatch` removes them.
- X11/Wayland/xkbcommon/Vulkan libraries are `dlopen`ed at runtime, so they're
  added to the rpath in `postFixup`.
- `doCheck = false`: the tests need external corpora.
- The optional `heif` feature is left off.

AI disclosure: I drafted the derivation with help from Claude (Claude Sonnet 5.5),
which is noted in the commit's `Assisted-by:` trailer. I built it, [ran it and
checked ...], and reviewed the result myself.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR.
  ...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597750
base-commit: 7183d147c69578d75b111a7290df212d9e3ba833
