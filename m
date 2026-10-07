From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] hammerspoon: init at 1.1.1
Date: Wed, 07 Oct 2026 04:16:42 +0000
Message-ID: <571174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571174
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Create the first version of hammerspoon, but also the first package with all the infrastructure for using xcode projects via swift-build.

This includes:
- `dumppif` which is a minimal implementation of xcodebuild which only supports the `-dumpPIF` option needed for swift-build to know what to do (mostly simple translation of the file contents)
- patching some `swift-build` paths which were originally hardcoded, but need to be our utilities instead
- an improved `sigtool` version

The dumppif package allows us to not do more changes to the abandoned xcbuild project.

The sigtool package in this cases uses the version I inherited in nix-community. It's not clear if we want to replace the original sigtool since it would require a mass rebuild in staging (both now and for every change). If we want to go that way, we can merge both packages. Otherwise the original sigtool can remain used in bootstrap forever while the patched version is used for building xcode projects.

This package itself is a bit messy, but I hope after another 2, we can extract the common parts and dependencies into a shared/generic builder. Especially the `settings.json` may become a common pattern.

This finally addresses https://github.com/NixOS/nixpkgs/issues/512622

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
GitHub: https://github.com/NixOS/nixpkgs/pull/571174
base-commit: aac1b89652627195e740232cb4e74a3b10de0074
