From: "twstagg" <twstagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.bc-detect-secrets: disable two diff-scanning tests everywhere
Date: Tue, 03 Nov 2026 05:00:33 +0000
Message-ID: <582549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582549
X-GitHub-Login: twstagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3Packages.unidiff` 1.0.0 → 1.0.1 makes `bc-detect-secrets` fail its own test phase, which makes `checkov` — its only consumer in nixpkgs — unbuildable. This disables the two affected tests unconditionally.

The fixture `test_data/sample.diff` ends with a block that restates a `diff --git` header for a file that block already described, and then names a *different* file in its `---`/`+++` pair:
```diff
diff --git a/setup.py b/setup.py
index 12ce201..02fcca5 200644
--- a/.secrets.baseline
+++ b/.secrets.baseline
```
unidiff 1.0.1 stopped starting a new file at a `---` header while a `diff --git` block is still open ([matiasb/python-unidiff#144](https://github.com/matiasb/python-unidiff/pull/144), which fixed [#143](https://github.com/matiasb/python-unidiff/issues/143)), so the parser is still on `setup.py` when it reaches `+++ b/.secrets.baseline`, and the long-standing target check raises `UnidiffParseError: Target without source`.

Both tests were already disabled on Darwin in [#578390](https://github.com/NixOS/nixpkgs/pull/578390). This drops the `isDarwin` gate so they are disabled everywhere, which leaves the other ~1170 tests running. `stdenv` was only needed for that gate, so it goes with it.

## Testing

**Parent commit — both fail:**
```
$ nix-build -A python3Packages.bc-detect-secrets -o result-bcds
FAILED tests/core/secrets_collection_test.py::TestScanDiff::test_filename_filters_are_invoked_first - unidiff.errors.UnidiffParseError: Target without source: +++ b/.secrets.bas...
FAILED tests/core/secrets_collection_test.py::TestScanDiff::test_success - unidiff.errors.UnidiffParseError: Target without source: +++ b/.secrets.bas...
= 2 failed, 1173 passed, 1 skipped, 32 deselected, 6 xfailed, 6 warnings in 33.90s =
$ NIXPKGS_ALLOW_INSECURE=1 nix-build -A checkov -o result-checkov
error: Cannot build '/nix/store/865ymakx3kyb7ic3119rj9yv7hq6qwzf-checkov-3.3.26.drv'.
       Reason: 1 dependency failed.
```
**This commit — both build:**
```
$ NIXPKGS_ALLOW_INSECURE=1 nix-build -A python3Packages.bc-detect-secrets -o result-bcds
/nix/store/94wzkg0ldycxjlvca980jnv0xi2nvzcn-python3.14-bc-detect-secrets-1.5.52
$ NIXPKGS_ALLOW_INSECURE=1 nix-build -A checkov -o result-checkov && ./result-checkov/bin/checkov --version
3.3.26
```
Verified on `x86_64-linux`:

- The two failures are `TestScanDiff::test_filename_filters_are_invoked_first` and
  `TestScanDiff::test_success` in
  `tests/core/secrets_collection_test.py`; everything else in the suite passed
  (1173 tests).
- `NIXPKGS_ALLOW_INSECURE=1` is needed to build (or even evaluate) `checkov` at all, because its dependency `python3Packages.ecdsa` carries CVE-2024-23342.
- `nixpkgs-vet` reports `Validated successfully` against `master` at `726becdefa58`.
- `nixfmt` clean; `deadnix` and `statix` report nothing on the changed file.
- The same expression change covers the `python313` variant as well — `nixpkgs-review` built both (below).

## Notes for reviewers

- **What changed in unidiff, precisely.** The raise is *not* the one added by
  [matiasb/python-unidiff#150](https://github.com/matiasb/python-unidiff/pull/150)
  ("target header without source header"), it is the pre-existing
  `current_file.target_file != target_file` check, reached because #144 changed the
  `---` handling. Reproduced with both releases against the real fixture, same
  interpreter (python 3.14), only unidiff swapped: 1.0.0 parses it into 5 files,
  1.0.1 raises. So the trigger is the malformed fixture meeting stricter parsing,
  not a new error path.
- **Not only a test-suite artifact.** With plugins configured, the library call
  itself changes behavior on that fixture:

  ```
  unidiff 1.0.0: SecretsCollection().scan_diff(diff)  -> returns, no secrets found
  unidiff 1.0.1: UnidiffParseError: Target without source: +++ b/.secrets.baseline
  ```
  `SecretsCollection.scan_diff` documents `:raises: UnidiffParseError`, so raising is
  inside its contract, but noticeably more inputs now reach it. The `detect-secrets`
  CLI is not affected on this path — its `audit --diff` compares two baselines and
  never parses a diff. Disabling the tests keeps the build green; it does not change
  that behaviour.
- **Alternatives considered.** nixpkgs has exactly one `unidiff` attribute, now at
  1.0.1, and five other consumers (`detect-secrets`, `buildbot`, `home-assistant`,
  `debian-devscripts`, `eaf-git`). Pinning this package to 1.0.0 would mean adding and
  maintaining a second `unidiff` for a single consumer while leaving those five on the
  new behaviour anyway. Marking `bc-detect-secrets` broken would take `checkov` out
  entirely to resolve a test failure. Disabling two named tests is the minimal change,
  and the tree already does exactly this: [#578390](https://github.com/NixOS/nixpkgs/pull/578390)
  disabled these same two names here for Darwin, and the sibling
  `python3Packages.detect-secrets` (1.5.0) has `test_filename_filters_are_invoked_first`
  and `test_success` in its `disabledTests` unconditionally today.
- **The sibling `python3Packages.detect-secrets` is not affected.** It pins
  `pytest7CheckHook` and builds on current `master` (substituted from the cache), so it
  needs no change here.
- **Darwin should be unaffected.** Those two names were added for Darwin in #578390;
  making them unconditional leaves Darwin's effective disable list exactly as it was.
  Not tested on Darwin — no Darwin builder here.

## AI disclosure

Per the automation/AI policy: this PR text and the commits were drafted with LLM assistance (pi agent "Bob", model Qwen3.8-Flash-Yamz). All changes were manually reviewed by me, built, and tested before submission; commits carry `Assisted-by:` trailers.

## `nixpkgs-review` result

Run with `nixpkgs-review rev e5b8371bdd63 --no-shell --print-result` against `master` at `726becdefa58`, commit `e5b8371bdd63`.

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.bc-detect-secrets
- python314Packages.bc-detect-secrets

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/582549
base-commit: 2c2a25b34f09bfc107bd9456c6bf380d38b68e26
