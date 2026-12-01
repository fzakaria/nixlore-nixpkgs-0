From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] maintainers/scripts/update-typst-packages: various improvements
Date: Tue, 01 Dec 2026 21:08:52 +0000
Message-ID: <596281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596281
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request consolidates several improvements to our existing `update-typst-packges.py` script, with the following goals:

- Catch dependency cycles to prevent fiascos like https://github.com/NixOS/nixpkgs/pull/595040 from happening again.
- Improve our notion of what's "included" in a package, which allows us to drop superfluous dependencies.
- Better detect imports in code, fixing problems like https://github.com/NixOS/nixpkgs/issues/507682.

I've made an effort of properly explaining my reasoning for 43abc72e12435999a002cbd3317d1f60f9ef5b68, the rest should be relatively self-explaining.

The dependency cycle that made us revert https://github.com/NixOS/nixpkgs/pull/595040 is now caught like this:
```
Generating metadata for xwysyy
Generating metadata for yaes
Generating metadata for zh-kit
Generating metadata for zhconv
Generating metadata for zebra-notes
Dependency cycle detected: zettyp-core_0_1_0 -> zettyp-lsp_0_1_0 -> zettyp-core_0_1_0
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/596281
base-commit: b3aee45cabaef58eec6d034ed68e4f10ef3d2a1c
