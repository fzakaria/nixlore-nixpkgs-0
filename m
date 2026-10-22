From: "erelbi" <erelbi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.sangfor-scp: init at 0.4.5
Date: Thu, 22 Oct 2026 17:52:56 +0000
Message-ID: <577475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577475
X-GitHub-Login: erelbi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `python3Packages.sangfor-scp`, a Python client for the Sangfor Cloud Platform (SCP) Open-API (VMs, networks, images, volumes, EIPs, tasks, alarms, metrics; EC2 AWS4-HMAC-SHA256 and token auth). It also ships the `scp-health` CLI, a read-only platform health report.

Homepage: https://github.com/erelbi/sangfor-scp (I am the upstream author and add myself as maintainer).

`enabledTestPaths = [ "tests" ]` because `packaging/smoke_test.py` in the repository root checks an installed system package and is not a unit test.

**AI disclosure:** this PR (package expression, maintainer entry, commit messages and this description) was prepared with Claude Code (Claude Opus 5.5); both commits carry an `Assisted-by:` trailer. I reviewed the changes before submission and will answer review questions myself. Verification: `nix-build -A python3Packages.sangfor-scp` on nixos-unstable (55 upstream tests pass, `pythonImportsCheck`), `./result/bin/scp-health --help`, and `nixfmt --check` on all changed files.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/577475
base-commit: 216591c3cca8800962fd3f50b8d83072742c2c23
