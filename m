From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] cargo-tauri: 2.12.6 -> 2.13.0
Date: Thu, 03 Dec 2026 00:13:33 +0000
Message-ID: <596864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596864
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps cargo-tauri to 2.13.0, with cargo-tauri.gst-plugin 0.0.1 -> 0.0.2 alongside.

2.13.0 adds `%U` to the desktop Exec line (tauri-apps/tauri#15929), so readest's workaround goes too.

The `TAURI_BUNDLER_GST_PLUGIN_PATH` patch has to stay for now. It makes the bundler use the plugin built in nixpkgs instead of downloading one (deb, rpm, pacman, AppImage and `tauri dev`). Upstream fixed tauri-apps/tauri#16686 a different way in tauri-apps/tauri#16711: the CLI now embeds the plugin, but as prebuilt .so files committed to the repo. That isn't released yet. So on the next bump nixpkgs still needs to swap in the from-source `cargo-tauri.gst-plugin`. The patch can't just be dropped.

Tested on x86_64-linux:
- `cargo-tauri.tests.hook` builds in the sandbox, and the bundled libgsttauriasset.so is identical to the nixpkgs plugin build
- `cargo-tauri.tests.version` builds
- dependents via nixpkgs-review-gha on 2026-12-03: 56 of 70 built on x86_64-linux and aarch64-linux, 28 of the 40 darwin-capable ones on aarch64-darwin. `eigenwallet`, `insulator2`, `samira`, `project-graph` and 8 darwin apps fail the same way on master.

cc @getchoo @happysalada @snue (gst-plugin maintainer)

Assisted by Claude Code for the patch and builds; I reviewed it.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/596864
base-commit: f005c12c3f5a34ede1ea0dd7b4579cb56237d06a
