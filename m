From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] beets-filetote: 1.3.5 -> 1.3.6, migrate to uv-build
Date: Sun, 18 Jan 2026 17:34:22 +0000
Message-ID: <481370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481370
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update beets-filetote from 1.3.5 to 1.3.6 and migrate to the new upstream `uv_build` build backend.

> Note: master already landed an equivalent 1.3.5 update (finalAttrs, unbroken, `pytestFlags`, namespace fix via `fetchpatch2`). This PR is now effectively a `1.3.5 -> 1.3.6` bump that removes the temporary patch.

### Changes

- **Version bump**: 1.3.5 → 1.3.6
- **Migrate build-system** from `poetry-core` to `uv-build` (upstream switched to the `uv_build` backend). A `postPatch` relaxes the upstream `uv_build>=0.11.21,<0.12` bound since nixpkgs ships uv-build 0.10.0.
- **Drop the namespace-package patch** (`fetchpatch2`): 1.3.6 ships a proper PEP 420 namespace package (no `beetsplug/__init__.py`), so other beets plugins are no longer shadowed without patching.
- **Dependency cleanup**: move `reflink`/`toml`/`typeguard` out of runtime `dependencies` (they are dev/test only upstream) and add `pytest-xdist` to the test inputs.

For a changelog, see the upstream release: [v1.3.6](https://github.com/gtronset/beets-filetote/releases/tag/v1.3.6).

All tests pass: `178 passed, 1 skipped` (skip is reflink-unsupported platform).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/481370
base-commit: 42f309b0fec22834e1e284e6dd76a1a3d1cc9c46
