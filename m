From: "thanegill" <thanegill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] changedetection-io: 0.53.6 -> 0.70.3; nixosTests.changedetection-io: init
Date: Mon, 09 Mar 2026 19:07:38 +0000
Message-ID: <498313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498313
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates changedetection-io from 0.53.6 to 0.70.3 and adds a NixOS test for the service and both browser backends.

Diff: https://github.com/dgtlmoon/changedetection.io/compare/0.53.6...0.70.3
Changelog: https://github.com/dgtlmoon/changedetection.io/releases/tag/0.70.3

Supersedes #500317. The earlier bot updates (#492485, #495058) broke at runtime because new dependencies were missing (#496696, reverted in #496698), so this PR syncs the dependencies by hand and tests the running service, not just the import.

## Package

- Dependencies follow upstream's `requirements.txt`.
- Builds with `pyproject = true`
- Runs upstream's unit test stage (`tests/unit` and `tests/llm`, the paths its CI uses) and `versionCheckHook`.
- Uses `finalAttrs`, `build-system`/`dependencies` and `nix-update-script`.

### License: unfree -> asl20

#480089 marked the package unfree because of the commercial licensing clause in upstream's README and `COMMERCIAL_LICENCE.md`. Upstream removed both in https://github.com/dgtlmoon/changedetection.io/pull/4445, first released in 0.60.7: `COMMERCIAL_LICENCE.md` is present at 0.60.6 and gone from 0.60.7 on. `LICENSE` is Apache-2.0, and `NOTICE` now says the project is licensed under Apache-2.0 with no contributor licence agreement. So `meta.license` goes back to `asl20`.

## NixOS test

`nixosTests.changedetection-io` (also `changedetection-io.tests`) runs the module with an nginx node serving a page that rewrites itself with JavaScript with all three methods: `requests`, `playwright` and `webdriver`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Testing details:

- x86_64-linux: package build with its 663 unit tests, `--version` and the import checks passing; `nixosTests.changedetection-io` passes all three subtests.
- aarch64-darwin: package build, 662 passed and 1 skipped.
- aarch64-linux: the test evaluates, but I haven't run it there.
- `nixfmt --check` on the changed files.

### AI assistance

Claude Code (Claude Opus 5.5) did the dependency audit, wrote the package changes, the NixOS test, and this description, and ran the builds and tests listed above. Both commits carry an `Assisted-by:` trailer. I reviewed the diff, the dependency list against upstream's `requirements.txt`, the license evidence, and the test results before submitting.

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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/498313
base-commit: f68485c594ed85cecca55ebedb7415d41e5c5bb6
