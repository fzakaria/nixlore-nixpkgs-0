From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/asusd: restore declarative configs on restart
Date: Sat, 01 Aug 2026 10:21:56 +0000
Message-ID: <548037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548037
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`asusd` opens its RON configuration files for writing and rewrites them when it starts. The NixOS module currently copies declared files into `/etc/asusd` only during activation, so runtime changes can replace the declared settings across service restarts. Pointing an `environment.etc` entry there at the Nix store also makes the daemon abort because the target is read-only.

This restores every config declared through `services.asusd.*Config` before the daemon starts and restarts the service when a declared source changes. `services.asusd.restoreConfigs` defaults to `true`; setting it to `false` preserves runtime changes across restarts. Config files that are not declared through the module remain mutable as before.

The NixOS test covers both modes: the default restores a modified `fan_curves.ron` after restart, while the opt-out preserves the runtime change.

Resolves #453262

Validation: [`nixosTests.asusd` on x86_64-linux](https://github.com/caniko/nixpkgs-review-gha/actions/runs/32779613318) at `c76a902bca9b`.

Automation disclosure: I used OpenCode with `openai/gpt-5.6-sol` to investigate the failure, draft the module changes and test, and prepare this PR text. I reviewed the diff and validation results.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/548037
base-commit: e94f5273503338968255304c56a94a4a4b4be426
