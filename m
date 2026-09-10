From: "ChanningHe" <ChanningHe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/komodo-periphery: fix path issues for docker, git, and system tools
Date: Thu, 10 Sep 2026 08:30:15 +0000
Message-ID: <561845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561845
X-GitHub-Login: ChanningHe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Periphery runs `docker`, `docker compose` and `git` via `sh -c`, but none of them were on the service PATH.

The module relied on `ExecSearchPath`, which has no effect on `$PATH` on NixOS: every unit already gets `Environment=PATH` from `enableDefaultPath`, and systemd only lets `ExecSearchPath` override `$PATH` when it is not set via `Environment=`.

Fix: replace `ExecSearchPath` with `path`.
- Always add `git` and `config.virtualisation.docker.package`. The docker CLI honours `DOCKER_HOST`, so remote Docker / Podman setups need it too.
- Add `/run/current-system/sw` and `/run/wrappers` when terminals are enabled.

Added new NixOS tests for `docker`, `docker compose`, `git`, and `bash`.
These tests resolve using the PATH provided to the unit by systemd.

Supersedes #561629 , thanks @RustyNova016 for the report.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/561845
base-commit: 3dc54db9fe63a53612c1cf51937e9cb6580c9f2f
