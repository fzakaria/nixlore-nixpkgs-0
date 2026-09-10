From: "remix7531" <remix7531@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Leanclient 0.13.2
Date: Thu, 10 Sep 2026 19:42:00 +0000
Message-ID: <561984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561984
X-GitHub-Login: remix7531
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3Packages.leanclient` 0.12.0 -> 0.13.2 ([changelog](https://github.com/oOo0oOo/leanclient/releases/tag/v0.13.2)), plus the `lean-lsp-mcp` changes that only become correct once that bump is in the same tree.

0.13.2 adds a runtime dependency on `watchfiles>=1.2.0`, imported at `leanclient/aio/client.py:40`; without it `pythonRuntimeDepsCheckHook` fails. The old `pythonImportsCheck = [ "leanclient" ]` missed it because `__init__.py` never imports the `aio` subpackage, so `leanclient.aio` is now checked too.

Both packages had `doCheck = false` despite having a usable Lean-free test subset. Those now run: 104 passed / 4 deselected for `leanclient`, 275 passed / 3 skipped / 3 deselected for `lean-lsp-mcp`. Everything still excluded builds a real Lean project via the test fixtures (elan, `lake exe cache get`, Mathlib).

`lean-lsp-mcp` also gains two runtime dependencies it always needed: `ripgrep`, which `lean_local_search` and `lean_verify` spawn as `rg`, and `anyio`, imported at `src/lean_lsp_mcp/__init__.py:7` and previously only reaching the closure via `mcp`.

The `leanclient` relaxation is dropped: against the current tree it was masking `leanclient>=0.12.1 not satisfied by version 0.12.0`. The `mcp` one stays; dropping it fails with `mcp==1.28.1 not satisfied by version 1.29.0`.

Supersedes #544816, which bumps only to 0.13.0, predating the new dependency.

Note: adding `watchfiles` means `python311Packages.leanclient` stops evaluating, because `python311Packages.watchfiles` does not (`anyio` to `sphinx-9.1.0 not supported for interpreter python3.11`). `anyio`, `httpx`, `sphinx` and `watchfiles` already fail identically on master.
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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/561984
base-commit: 404c164c9747873e517725a0b4a6047e830998de
