From: "lordgreg" <lordgreg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rodeo: init at 0.6.0
Date: Mon, 28 Sep 2026 17:07:19 +0000
Message-ID: <567946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567946
X-GitHub-Login: lordgreg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

   Dual-pane terminal file manager with Vim-style keybindings, written in Rust. Packages the v0.6.0 GitHub release via fetchFromGitHub, built with rustPlatform.buildRustPackage against the project's committed Cargo.lock.

   Two tests are skipped in checkPhase, both sandbox artifacts rather than real bugs:
   - config::tests::a_start_directory_that_no_longer_exists_falls_back_to_home expects $HOME to exist; Nix's build sandbox deliberately sets it to a nonexistent /homeless-shelter path to catch impure builds.
   - updater::tests::macos_new_version_available assumes a macOS update-check context this sandbox doesn't provide.

   Both are covered by 'cargo test --locked --all' on a normal host in the project's own CI.

   Assisted-by: pi coding agent (Anthropic Claude Sonnet 5) — package.nix, the commit message, and this PR description were drafted with AI assistance and reviewed by me before submission.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/567946
base-commit: 09ffa5338a0f7dd8dda5dc9264a276dee1a97c33
