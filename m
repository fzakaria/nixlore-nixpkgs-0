From: "HugoMartel" <HugoMartel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] rocqide & rocqide-server packages
Date: Thu, 23 Jul 2026 19:41:07 +0000
Message-ID: <544993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993
X-GitHub-Login: HugoMartel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RocqIDE and RocqIDE-Server are both built from the Rocq repository. These packages are added to the rocqPackages package set.

The derivations are inspired by the opam scripts from the [Rocq repo](https://github.com/rocq-prover/rocq/blob/master/coqide-server.opam) and the `rocq-core` derivation.

I started working on the `rocqide` derivation before seeing #537939, feel free to discard my attempt if @Skyb0rg007 already has something better or already done.

For `rocqide-server` everything is still written using `coq`, so the "rocq" is simply a symbolic link, and RocqIDE still uses `coqide-server` by default. I am unsure if this is the best way to achieve what I wanted.

*I didn't add maintainers because I didn't know if people already wanted or were maintaining it previously through the `coq` compat derivation with the `buildIde` flag*

I didn't add the `release` attribute set in each rocqDerivation since I didn't really get how it worked, and built with fakeHashes without any trouble.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/544993
base-commit: 702bd73595507fbbc3108efa20e1c00125c0fb7a
