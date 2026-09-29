From: "rokokol" <rokokol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.parsedmarc: move integrations into optional-dependencies
Date: Tue, 29 Sep 2026 17:11:16 +0000
Message-ID: <568328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568328
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 11.0, parsedmarc declares its output and mailbox integrations as extras: `elastic`, `opensearch`, `kafka`, `s3`, `gelf`, `loganalytics`, `msgraph`, `gmail`, `postgresql` and `all` ([pyproject.toml](https://github.com/domainaware/parsedmarc/blob/11.0.2/pyproject.toml), [domainaware/parsedmarc#883](https://github.com/domainaware/parsedmarc/issues/883)). The recipe still lists every integration as a hard dependency, so a consumer that only uses the parser pulls all of them.

This change follows the upstream split:

- `dependencies` are the upstream base dependencies. `httpx` and `python-dateutil` are now listed directly, because the core imports them. `dateparser`, `requests`, `urllib3` and `elasticsearch-dsl` are gone, because 11.x no longer depends on them.
- The integrations move to `optional-dependencies`, with the same names as upstream. `all` excludes `postgresql`, as upstream does.
- The `parsedmarc` application, which `services.parsedmarc` runs, still carries every extra, so the module's outputs keep working.
- `pytz` is added to `nativeCheckInputs`. One test imports it, and it used to arrive through `dateparser`.

The library closure drops from 1.1 GiB to 279.5 MiB on x86_64-linux. The application stays at 1.1 GiB.

This touches the same recipe as #566282. I am glad to rebase on top of it, whichever lands first.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests]. `nixosTests.parsedmarc` does not evaluate on master, because of the Dovecot 2.4 module change that #566282 addresses.
  - [ ] [Package tests] at `passthru.tests`, which is `nixosTests.parsedmarc` above. The package's own test suite passes in `checkPhase` (1022 passed).
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

This change and this description were prepared with Claude Code (claude-opus-5-5). I reviewed the diff and the build and test results before submission.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/568328
base-commit: 66634b008dd376208b94c386c0be1c496a3a3531
