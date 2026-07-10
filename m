From: "Samuel-Martineau" <Samuel-Martineau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Janet: Prototype setup hooks and bundles
Date: Fri, 10 Jul 2026 05:01:13 +0000
Message-ID: <540208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540208
X-GitHub-Login: Samuel-Martineau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that Janet support in Nixpkgs was very barebones. Notably, I do not believe that there currently is a convenient way to manage Janet packages from Nix. I believe that a key part of this is that Janet used to relegate package management to an external tool, `jpm`, which came with quite a few caveats. Since then, Janet has standardized into a new system called "bundles", which have been part of its standard library for [over two years now](https://github.com/janet-lang/janet/commit/9c437796d3665cf8bf0754100eece2c372ac5ab9). This PR is a prototype for expanding Janet support in Nixpkgs based on this new system.

@peterhoeg, I believe that you are the current Janet maintainer for Nixpkgs. I would love to have your opinion on this.

## Things done

+ Refactor Janet and JPM into a new scope, `janetPackages`.
+ introduce hooks for installing a Janet bundle, and for shimming a JPM-style project for bundles.
+ Introduce `buildJanetBundle`, a `mkDerivation`-style function based on the above hooks.
+ Add Spork, the official "Contrib" library. 
+ Introduce a setup hook so that Janet packages are added to the `JANET_PATH`.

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
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/540208
base-commit: a55048a53c27e59309d0c641d8acd72b5651920e
