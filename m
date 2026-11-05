From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.openusd: 26.05 -> 26.11.1
Date: Thu, 05 Nov 2026 19:44:31 +0000
Message-ID: <583758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583758
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #583070.

Bumps OpenUSD 26.05 -> 26.11.1, which fixes:
- CVE-2026-92211 / [GHSA-75r4-2rhh-hrxw](https://github.com/PixarAnimationStudios/OpenUSD/security/advisories/GHSA-75r4-2rhh-hrxw): race / double free in `CrateFile::_ReadPathsImpl` when parsing `.usdc`/`.usdz` files with crate version < 0.4.0
- [GHSA-qgc5-vc49-x7jw](https://github.com/PixarAnimationStudios/OpenUSD/security/advisories/GHSA-qgc5-vc49-x7jw), [GHSA-5hf7-7jmm-gqcf](https://github.com/PixarAnimationStudios/OpenUSD/security/advisories/GHSA-5hf7-7jmm-gqcf): command injection in `usdview` / `usdedit`

Changelog: https://github.com/PixarAnimationStudios/OpenUSD/blob/v26.11.1/CHANGELOG.md

Notable changes:
- **Behaviour change:** binary crate files (`.usd`/`.usdc`) older than version 0.4.0 are now rejected at read time (upstream security fix; `usdupdatecrate` can upgrade such files).
- Upstream moved to the VFX Reference Platform 2025 dependency baseline (oneTBB, OpenImageIO 3, newer OCIO/OpenEXR/Alembic/Qt); nixpkgs already satisfies these.
- Enable `PXR_BUILD_OPENIMAGEIO_PLUGIN`: it provides OpenImageIO-based texture loading for Hydra, and since 26.11 it is also required for OSL support (`sdrOsl` links `OpenImageIO::OpenImageIO`, which upstream only resolves when the OIIO plugin is enabled). OpenImageIO was already an unconditional build input.
- Upstream now installs the Python bindings into `lib/pythonX.Y/site-packages` by default, so `PXR_PYTHON_INSTALL_DIR` is set explicitly and the `postInstall` move is dropped.

Not backportable as-is: release-26.05 is still on 25.05.01, so the stable fix is a separate PR with a targeted patch. See #584455

Testing (x86_64-linux):
- `python3Packages.openusd` and `openusd` (with `withTools`/`withUsdView`) build; `pythonImportsCheck` passes.
- Opened Pixar's [Kitchen_set](https://openusd.org/release/dl_downloads.html) sample (mixed `.usda`/crate 0.8.0): loads fully via Python (2742 prims), opens in `usdview`, and renders correctly with `usdrecord`.
- A crate file with its version bytes changed to 0.3.0 is rejected with "Cannot read asset ... with obsolete version".

This PR (code, commit message and description) was prepared with the help of Claude Code (claude-opus-5-5); I reviewed the changes and verified the results above.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. (tested usdview)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/583758
base-commit: 222592051ad154df6041123d71c419cc66303f67
