From: "rachalaraj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cliproxyapi: init at 7.2.137, nixos/cliproxyapi: init
Date: Fri, 21 Aug 2026 11:43:29 +0000
Message-ID: <555033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555033
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **Package**: Adds [CLIProxyAPI](https://github.com/router-for-me/CLIProxyAPI) at version `7.2.137` from source with `buildGoModule`.
  - Installs the official `cli-proxy-api` binary.
  - Adds a symlink from `cliproxyapi` to `cli-proxy-api`.
  - Copies `config.example.yaml` to `$out/share/doc/cliproxyapi/`.

- **NixOS Module**: Adds `services.cliproxyapi` in `nixos/modules/services/networking/cliproxyapi.nix`.
  - Runs the service as a systemd unit with `DynamicUser = true`.
  - Sets `StateDirectory = "cliproxyapi"` and `environment.HOME = "/var/lib/cliproxyapi"` for data storage.
  - Supports declarative YAML settings, secret files (`environmentFile`, `configFile`), and the `localModel` flag.

- **NixOS Test**: Adds a VM test in `nixos/tests/cliproxyapi.nix`. The test verifies service start, open port `8317`, and `/v1/models` HTTP 200 response.

- **Release Notes**: Adds an entry under `## New Modules` in `nixos/doc/manual/release-notes/rl-2611.section.md`.

This PR supersedes #532540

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
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/555033
base-commit: 9466874b77e2632069febaced0b748e0f260fc3a
