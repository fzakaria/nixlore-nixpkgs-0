From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Improve chicken and egg cross compilation
Date: Fri, 09 Oct 2026 04:39:20 +0000
Message-ID: <571984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571984
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- `stfl`: use the target's `ar` and `ranlib` whenever cross-compiling.
- `chicken`: enable parallel building and `__structuredAttrs`, move the runtime into a `lib` output, fix static builds, and build a cross chicken when the target platform differs from the host platform.
- `eggDerivation`: switch to `lib.extendMkDerivation`, and move what is only used at build time (objects, link files, `.egg-info`) into a `dev` output.
- Cross builds of eggs use `chicken-install -target`, with the cross chicken patched to install into the egg's outputs. Each egg propagates its build for the build platform, which the cross chicken loads when compiling code that imports it.
- `chickenPackages` and `chickenEggs` are made with `makeScopeWithSplicing'`.
- Fix eggs that failed to cross-compile (`bind`, `crypt`, `magic-pipes`), and mark `libyaml` broken on ARM outside Darwin.
- Document cross-compilation and the outputs in the CHICKEN section of the manual.

### Results

These results were obtained by building all eggs from an x86_64-linux buildPlatform, either native or cross to an aarch64-linux hostPlatform (with pkgsCross.aarch64-multiplatform).

| package set | success | fail | dependency failed |
|---|---|---|---|
| CHICKEN 5, native | 608 | 14 | 0 |
| CHICKEN 5, cross | 601 | 1 | 20 |
| CHICKEN 6, native | 278 | 1 | 0 |
| CHICKEN 6, cross | 276 | 0 | 3 |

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
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/571984
base-commit: 9f71442d75c0bb0179af14578415d0a14b6f3963
