From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emilua: 0.12.1 -> 0.12.2
Date: Wed, 02 Dec 2026 17:50:32 +0000
Message-ID: <596726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596726
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `emilua` from 0.12.1 to 0.12.2.

Upstream changes: <https://gitlab.com/emilua/emilua/-/compare/v0.12.1...v0.12.2>

Emilua 0.12.2 requires Boost >= 1.92, while the default `boost` in nixpkgs is still 1.91. This uses `boost192` explicitly and keeps `passthru.boost` in sync so dependent plugins keep building. It can go back to `boost` once the default is bumped.

The existing `use-luajit-default-allocator.patch` still applies unchanged.

### AI disclosure

This PR was prepared with assistance from OpenCode (DeepSeek 4.1 Flash 1017). The change was reviewed, built, and tested by @lucasew, who is accountable for the submission.

The `nixpkgs-review rev HEAD -b master` run built all 9 impacted packages on x86_64-linux:

- `emilua`
- `emiluaPlugins.beast`
- `emiluaPlugins.botan`
- `emiluaPlugins.bech32`
- `emiluaPlugins.secp256k1`
- `emiluaPlugins.tdlib`
- `emiluaPlugins.this-thread`
- `emiluaPlugins.qt5`
- `emiluaPlugins.qt6`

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
GitHub: https://github.com/NixOS/nixpkgs/pull/596726
base-commit: 177fc9cb9e5110e2967ba5827b45298dcd4baf5f
