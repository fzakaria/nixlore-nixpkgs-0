From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] libretranslate: 1.9.0 -> 1.9.5; modernize
Date: Wed, 18 Mar 2026 18:10:11 +0000
Message-ID: <501086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501086
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Modernize argos-translate-files the package a bit by fetching from GitHub, removing the recursive attribute set, and enabling checks.
1. Modernize libretranslate a by removing the recursive attribute set and using `writableTmpDirAsHomeHook`. I've also removed the `pytestCheckHook` and re-enabled `doCheck` because the test suite requires network access but checks need to be enabled for `writableTmpDirAsHomeHook` (specifically, for `nativeCheckInputs` to do anything).
3. Update  argos-translate-files from 1.4.1 to 1.4.4.
5. Update from 1.9.0 to 1.9.5.

I've kept keeping the dependency on argostranslate (upstream) instead of the libretranslate version ([argos-translate-lt](https://github.com/argosopentech/argos-translate/compare/master...LibreTranslate:argos-translate:master)). [According to upstream](https://community.libretranslate.com/t/whats-the-future-of-the-argos-translate-dependency-in-libretranslate/2156), this is a temporary fork.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/501086
base-commit: 5db1ac51c404fa61bd579108a3ffa4d56628fa15
