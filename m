From: "ja0nz" <ja0nz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] beszel-agent: add dataDir option
Date: Wed, 18 Mar 2026 00:03:33 +0000
Message-ID: <500866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500866
X-GitHub-Login: ja0nz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description

Adds a `dataDir` option to the `beszel-agent` NixOS module, allowing users
to configure a custom data directory. Defaults to `/var/lib/beszel-agent` which is
the default location:
https://github.com/henrygd/beszel/blob/e4e0affbc18b7df639fa2425251fe4484db4066a/agent/data_dir.go#L32

### Motivation

Without this option, there is no way to declaratively configure where
beszel-agent stores its data, and `DATA_DIR` cannot be set.

### Changes

- `nixos/modules/services/monitoring/beszel-agent.nix`: add `dataDir` option

### Testing

Tested on NixOS with a local deployment.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/500866
base-commit: 745da47169ec3a17edb6ad6bc7fcb013fdf098a4
