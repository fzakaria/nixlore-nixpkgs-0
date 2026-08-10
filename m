From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] treewide: enable strictDeps and structuredAttrs for various low-level packages
Date: Mon, 10 Aug 2026 12:10:11 +0000
Message-ID: <551108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551108
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A big move towards having `strictDeps` and `structuredAttrs` enabled on the paths to

* tests.stdenv
* pkgsi686Linux.tests.stdenv
* pkgsMusl.tests.stdenv
* gccgo
* pkgsi686Linux.gccgo
* hello
* pkgsi686Linux.hello
* pkgsMusl.hello
* dust
* pkgsi686Linux.dust
* pkgsMusl.dust

as tested via `nixpkgs-review` (and by me rebuilding my system configurations with `strictDepsByDefault` and `structuredAttrsByDefault` enabled). A number of low-level builders need to be adapted with more care than these packages, for which required changes are more limited in scope.

This PR is not intended to be merged (unless some brave soul wants to take responsibility for that - it should Just Work, but it would be harder to debug if it doesn't), but as a centralized PR I can link to for the individual package PRs.

Currently re-running nixpkgs-review because staging moved between pre-testing and making this PR.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/551108
base-commit: ce35d8a4f41b0ab6cf4a1a4bd0a0e528d4217693
