From: "nguyenphivn" <nguyenphivn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fcitx5-ngosen: init at 1.6.4
Date: Sun, 18 Oct 2026 14:11:00 +0000
Message-ID: <575620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575620
X-GitHub-Login: nguyenphivn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ngó Sen is a Vietnamese input method engine for Fcitx5: https://github.com/ngosen/ngosen

I maintain it upstream, so I am adding myself as maintainer. The package is based on the flake in the upstream repository (`nix/package.nix`), with the version and source pinned. The Rust core's crates are vendored in the source tree and built offline, so there is no `cargoHash`.

Tested on x86_64-linux, in a `nixos/nix` container against nixos-unstable: the build passes with its 59 tests (`doCheck`). The upstream X11 smoke test (`nix/x11-smoke.nix`) passed on 1.5.2; I have not rerun it on 1.6.4. I have not run `nixpkgs-review` or tested on aarch64-linux.

Drafted with Claude Code (claude-opus-5-5); commits carry an `Assisted-by:` trailer. I review it before marking this ready.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/575620
base-commit: 44a38dd0ea1633520bf617f7642b2f45884f16da
