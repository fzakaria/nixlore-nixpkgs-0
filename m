From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] prettier: don't put anything in package root, and wrap plugins properly
Date: Thu, 23 Oct 2025 00:37:53 +0000
Message-ID: <454726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454726
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes https://github.com/NixOS/nixpkgs/issues/453920

Also fixes the following evaluation error when adding plugins(error generated with `nix-build -E 'with import ./. {}; prettier.override { plugins = with pkgs.nodePackages; [prettier-plugin-go-template]; }'`):

Evaluation Error
```
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'prettier-3.6.2'
         whose name attribute is located at /home/thehedgehog/software/nixpkgs/main/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'installPhase' of derivation 'prettier-3.6.2'
         at /home/thehedgehog/software/nixpkgs/main/pkgs/by-name/pr/prettier/package.nix:150:3:
          149|
          150|   installPhase = ''
             |   ^
          151|     runHook preInstall

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'packageName' missing
       at /home/thehedgehog/software/nixpkgs/main/pkgs/by-name/pr/prettier/package.nix:106:57:
          105|     let
          106|       pluginDir = "${plugin.outPath}/lib/node_modules/${plugin.packageName}";
             |                                                         ^
          107|
```
I've also validated that the plugin is available when running the command.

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/454726
base-commit: d792a6e0cd4ba35c90ea787b717d72410f56dc40
