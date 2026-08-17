From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] python3Packages.py-key-value-aio: 0.3.0 -> 0.4.5
Date: Mon, 17 Aug 2026 23:15:11 +0000
Message-ID: <553746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553746
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `py-key-value-aio` to 0.4.5 so it satisfies FastMCP 3.4.7's declared `>=0.4.4,<0.5.0` requirement.

Upstream consolidated the package at the repository root in 0.4.5. Build that root project with its new `beartype` and `typing-extensions` dependencies, preserve the existing optional dependency groups, and retain the focused offline FileTree and Memory tests. Remove the obsolete `py-key-value-shared` and `py-key-value-shared-test` packages in separate commits and provide throwing migration aliases.

The 0.4.5 FileTree implementation requires `TextFileWrapper.flush()`, so update `aiofile` from 3.8.6 to 3.12.3 in the same PR. Switch its build backend from `setuptools` to `hatchling`, require Python 3.11 or newer, remove the obsolete `caio` dependency relaxation, and patch the source's stale `version = "3.9.0"` metadata to the packaged version. (existing issues discovered looking at https://r.ryantm.com/log/python3Packages.aiofile/2026-08-13.log)

Update `caio` from 0.10.1 to 0.12.3. The 0.12.3 source tag still declares `version = "0.10.2"` in `pyproject.toml`, while `caio.__version__` reads installed distribution metadata, so patch that value to the packaged version. (existing issues discovered looking at https://r.ryantm.com/log/python3Packages.caio/2026-08-13.log)

Changelogs:

- https://github.com/mosquito/caio/compare/0.10.1...0.12.3
- https://github.com/mosquito/aiofile/compare/3.8.6...3.12.3
- https://github.com/strawgate/py-key-value/compare/0.3.0...0.4.5

## Verification

- `nix-build -A python3Packages.caio --no-out-link` (`41 passed`, `164 skipped`)
- `nix-build -A python3Packages.aiofile --no-out-link` (`148 passed`, `141 deselected`)
- `nix-build -A python3Packages.py-key-value-aio --no-out-link` (`142 passed`, `3 skipped`)
- `nix-build -A python3Packages.pydocket -A python3Packages.fastmcp-slim --no-out-link`
- FastMCP's enabled Nix test suite (`5787 passed`, `8 skipped`, `14 xfailed`)
- Runtime metadata assertions for `caio.__version__ == "0.12.3"`, `importlib.metadata.version("caio") == "0.12.3"`, and `importlib.metadata.version("aiofile") == "3.12.3"`
- `nix-shell --run 'treefmt pkgs/development/python-modules/caio/default.nix pkgs/development/python-modules/aiofile/default.nix pkgs/development/python-modules/py-key-value-aio/default.nix pkgs/top-level/python-aliases.nix pkgs/top-level/python-packages.nix'`
- All [PR checks](https://github.com/NixOS/nixpkgs/actions/runs/32411350402) passed, including treefmt, nixpkgs-vet, and evaluation on aarch64-darwin, aarch64-linux, and x86_64-linux

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/tree/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/tree/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/tree/master/pkgs/test

Assisted-by: OpenAI Codex (GPT-5). I reviewed and take responsibility for this contribution.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/553746
base-commit: 15c0c8aac1e5bdeb6cb4fc46b182e9a869b1de88
