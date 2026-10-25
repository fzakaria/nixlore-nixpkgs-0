From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] terracotta: fix compatibility with EasyTier 2.7.0
Date: Sun, 25 Oct 2026 15:05:43 +0000
Message-ID: <578847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578847
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream issue (chinese): https://github.com/burningtnt/Terracotta/issues/141#issuecomment-6347211895

> Terracotta has a compatibility issue with EasyTier v2.7.0: launching EasyTier with CLI arguments causes dynamic port forwarding to be rejected due to its read-only configuration policy.
> - Terracotta [launches EasyTier using only CLI arguments, then dynamically adds port forwarding rules via `port-forward add`](https://github.com/burningtnt/Terracotta/blob/295df0ef162363f1ed9c272cb0d0a0bbfe6267fa/src/easytier/executable_impl.rs).
> - EasyTier registers CLI-only instances as [`STATIC_CONFIG`](https://github.com/EasyTier/EasyTier/blob/v2.7.0/easytier/src/core.rs#L1643), which includes the [`READ_ONLY`](https://github.com/EasyTier/EasyTier/blob/v2.7.0/easytier-core/src/instance/manager.rs#L150) permission.
> - As a result, dynamic configuration changes are rejected with the error [`configuration file is read-only`](https://github.com/EasyTier/EasyTier/blob/v2.7.0/easytier-core/src/management/instance_rpc/mod.rs#L235).
> I've tested a working local patch that generates a writable TOML configuration file for each session, launches EasyTier with `--config-file`, and removes the file on exit.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/578847
base-commit: 8e87351979ee0b72041974f2a6d8d70a77351ed7
