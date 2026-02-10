From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] psysh: refactor
Date: Tue, 10 Feb 2026 07:56:30 +0000
Message-ID: <488986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488986
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove a need for composerVendor should fix:
```
… while evaluating derivation 'nixpkgs-update-script'
   whose name attribute is located at /home/alex/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:536:13

 … while evaluating attribute 'shellHook' of derivation 'nixpkgs-update-script'
   at /home/alex/git/nixpkgs/maintainers/scripts/update.nix:275:3:
    274|   '';
    275|   shellHook = ''
       |   ^
    276|     unset shellHook # do not contaminate nested shells

 (stack trace truncated; use '--show-trace' to show the full, detailed trace)

 error: attribute 'composerLock' missing
 at /home/alex/git/nixpkgs/pkgs/build-support/php/builders/v2/build-composer-project.nix:111:20:
    110|           args.passthru.updateScript
    111|             or (if finalAttrs.composerVendor.composerLock == null then nix-update-script { } else null);
       |                    ^
       112|       };
```
Related to https://github.com/NixOS/nixpkgs/pull/488541

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/488986
base-commit: d61e848bfa8b3666f8186ef46f38648b742a3e1f
