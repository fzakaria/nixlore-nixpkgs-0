From: "oeilvert1997" <oeilvert1997@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/librechat: add localDB.enable/localDB.name options
Date: Thu, 17 Sep 2026 18:39:04 +0000
Message-ID: <564312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564312
X-GitHub-Login: oeilvert1997
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deprecates enableLocalDB in favor of services.librechat.localDB.enable, and adds services.librechat.localDB.name to let users choose the database name used by LibreChat's local MongoDB instance.

localDB.name defaults to "test", matching MongoDB's previous implicit fallback when no database name is given, so this is not a breaking change: existing deployments are unaffected by default.

Users who want a properly named database instead (e.g. "LibreChat") can opt in by setting localDB.name; the 26.11 release notes document a manual migration procedure using mongodump/mongorestore for that case. I verified this migration procedure myself on my own NixOS system, using `nix shell nixpkgs#mongodb-tools` and `nix shell --impure nixpkgs#mongodb` to run a local MongoDB instance and confirm it works as documented.

Closes #563577

Assisted-by: Claude (claude-sonnet-5)

This pull request description was drafted with the assistance of an LLM-based AI tool (Claude). All technical claims were personally verified by me on my own system before submission.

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/564312
base-commit: 14a11f78aaef2f642d9788c307c2c696af7cf619
