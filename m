From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] csound: 7.0.0-beta.10 -> 7.0.0, add withPlugins
Date: Sun, 25 Oct 2026 08:53:13 +0000
Message-ID: <578688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578688
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `csound` from 7.0.0-beta.10 to [7.0.0](https://github.com/csound/csound/releases/tag/7.0.0) and add plugin selection from [csound/plugins](https://github.com/csound/plugins):
```nix
csound.withPlugins (plugins: [ plugins.stk plugins.fluid ])
```
`csound-plugins` builds all supported groups (12 on Linux, 11 on Darwin). The pinned commit includes Csound 7 ports missing from the latest tag. Small patches fix API metadata, const types, and GMM headers; a workaround avoids a Clang 21 compiler crash. The wrapper preserves core plugins and caller-supplied plugin paths. This also restores Darwin support and drops unused Csound 6 dependencies.

Validation:

- Core builds on x86_64-linux and aarch64-darwin: 1,161 upstream CSD tests pass on each, with 9 upstream skips.
- Both packages' `passthru.tests` pass on both platforms: version, plugin loading, STK/FluidSynth rendering, caller plugin paths, and Faust standard-library rendering. Plugin CTest suites pass too.
- CsoundQt, Liquid War, and the `faust2csound` wrapper build on x86_64-linux. CsoundQt and Liquid War command-line smoke tests pass.
- `treefmt`, CI parse checks (stable/latest Nix and Lix), and `nixpkgs-vet` pass. The CI checks used an isolated Nix config and a temporary XDG cache.
- `nixpkgs-review` passes on x86_64-linux: 7 built, 0 failed (`csound`, `csound-plugins`, `csound-qt`, `faust2csound`, `liquidwar`, `nixpkgs-manual`, `solfege`).

A generated `faust2csound` plugin still fails to compile against the Csound 7 API. The same test fails on the existing beta.10 package. The new Faust opcode plugin passes its render test.

The legacy `nixpkgs-lint` script reports missing maintainers because it does not read the current maintainer metadata format; evaluation confirms `hlolli` on both packages. Its name, platform, license, description, and collision checks pass. ARM Linux evaluation passes, but its configured builder is unavailable.

Codex (GPT-6) assisted with the code, tests, review, commit messages, and this PR text. This draft awaits author review under the automation/AI policy.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/578688
base-commit: 83b18b3abd74ef85367449b7e86250635adaeede
