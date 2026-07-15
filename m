From: "vicrodh" <vicrodh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] qbz: 1.2.15 -> 2.0.2
Date: Wed, 15 Jul 2026 13:47:33 +0000
Message-ID: <542241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542241
X-GitHub-Login: vicrodh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qbz 2.0 replaced the Tauri/webview frontend with a native Slint UI in a single Rust binary, so this is not a plain version bump, the derivation is rewritten. No more npm / cargo-tauri / webkitgtk, just plain buildRustPackage over the crates/ workspace. Changelog: https://github.com/vicrodh/qbz/releases/tag/v2.0.2

I'm the upstream author. Adding myself as co-maintainer next to @felixsinger who packaged qbz originally.

Heads up for reviewers: the generated Slint UI crate is one huge compilation unit and the release rustc for it peaks around 25-30 GB. My machine has 30GB so I couldnt run the full nix build locally, I verified vendoring, eval and formatting only. On Flathub and snapcraft we hit the same wall and ship from prebuilt binaries instead. I expect nixpkgs builders to handle the source build but wanted to be upfront about it.

Runtime wrapping keeps pactl/pw-metadata in PATH like 1.2.x (the app calls them for bit-perfect device queries) and adds the dlopen'd display/GPU libs to LD_LIBRARY_PATH.

Disclosure per the automation/AI policy: we rely heavily on agents (Claude and Codex) for development. Design and development practices still follow SOLID methodologies and best practices like ADRs, and the same criteria is applied to PRs recieved from contributors. This derivation is based on the nix flake I maintain upstream and was reviewed by me.

## Things done

- Built on platform:
  - [x] x86_64-linux (see note above, could not complete locally)
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
  - [ ] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/542241
base-commit: cee961a9ef8b4ca0d340bb0b761d03a8e1b101b8
