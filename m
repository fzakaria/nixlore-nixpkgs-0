From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] trilium-desktop: declare as unfree because of CKEditor premium features
Date: Wed, 02 Sep 2026 18:50:54 +0000
Message-ID: <559240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559240
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!NOTE]
> This PR deliberately diverges from the requirement that a backport requires a former accepted PR on the master. The PR on master was made obselete by #554847. See [the master PR](https://github.com/NixOS/nixpkgs/pull/553729#issuecomment-5387270366) & [this issue](https://github.com/NixOS/nixpkgs/issues/553730#issuecomment-5407147036) for more details.

Fixes #553730
Would be made obsolete by a backport of the newest Trilium version onto 26.05.

ping maintainers @FliegendeWurst @eliandoran

## Original PR description

Since commit TriliumNext/Trilium@3b579a3, the prebuilt binary release of Trilium includes the proprietary dependency `ckeditor5-premium-features`. This makes the release as downloaded from GitHub proprietary & possibly even illegal to distribute because of the combination of built AGPL source code with a non-AGPL-compatible dependency.

Therefore this PR declares the trilium-* packages as (also) unfree to avoid future versions of the trilium-* derivation to be cached by Hydra & to inform users about this change.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs. (**see NOTE at top**)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/559240
base-commit: c2416fef79b48de674bec9b8564b41393ac9018b
