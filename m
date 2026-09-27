From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildstream: run the pytest suite as a NixOS VM test
Date: Sun, 27 Sep 2026 23:07:38 +0000
Message-ID: <567691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567691
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildbox-casd` finds `buildbox-fuse` on `PATH` and defaults to real FUSE-based staging, which needs `/dev/fuse` and a working mount path via setuid `fusermount3` — neither of which the Nix build sandbox provides. `buildstream`'s own package worked around this by forcing `BUILDBOX_STAGER=copy-or-link`, and separately patched the `/usr/bin/env sh` shebang used by the dummy buildbox-casd scripts in `tests/internals/cascache.py`, which doesn't exist in the sandbox either.

This adds `nixosTests.buildstream` and points `passthru.tests.pytest` at it instead of the sandboxed derivation check: `programs.fuse.enable` gives the VM real `/dev/fuse` + `fusermount3` access, so the suite exercises the actual FUSE-backed staging path rather than the copy-or-link fallback.

The main derivation no longer builds the pytest suite or its test-fixture inputs at all — those only matter for the VM test now. `versionCheckHook` stays on the main derivation's install-check as before.

`bst` is a `buildPythonApplication`, so its own site-packages only contains buildstream's own files, not the propagated runtime deps (protobuf, grpcio, click, ...) that only reach the wrapped `bst` script's own `PYTHONPATH`; `toPythonModule` reinterprets it as a regular library so `withPackages` pulls in its full dependency closure for `pytest` to import from.

The default `diskSize = "auto"` only sizes the VM's root filesystem to fit the system closure, with no scratch space; the suite builds real CAS/cache artifacts under pytest's basetemp for hundreds of parametrized cases, easily exceeding that. Disk/memory sizing is bumped to comfortably cover a full run.

Verified: `nix-build -E 'let pkgs = import ./. {}; in pkgs.nixosTests.buildstream.test'` completes successfully (full suite, ~21 minutes).

> [!NOTE]
> This was produced with the assistance of an LLM (Claude Code, model claude-sonnet-5), reviewed and taken responsibility for by me. See the `Assisted-by` trailer on the commit.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/567691
base-commit: bd9baa89a4a9f3198612d09f140de6d484824179
