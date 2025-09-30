From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] unixtools: ensure packages have pname and version
Date: Tue, 30 Sep 2025 16:42:36 +0000
Message-ID: <447530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447530
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!IMPORTANT]
>
> Depends on
>
> - #447526

Adds `pname` and `version` attributes to the derivations in `unixtools`.

Certain packages are missing `pname` or `version` attributes, the latter of which is problematic given we do:

https://github.com/NixOS/nixpkgs/blob/249c11a05037a4d0312daec87231201a5e482972/pkgs/top-level/unixtools.nix#L47

Example failure:
```console
nix-repl> legacyPackages.aarch64-darwin.unixtools.more.version
error:
       … while evaluating the attribute 'aarch64-darwin.unixtools.more.version'
         at /nix/store/nb3xkg0x8gf3hwajaszm37dzjikcahpc-source/pkgs/top-level/unixtools.nix:47:30:
           46|           inherit provider;
           47|           inherit (provider) version;
             |                              ^
           48|         }

       error: attribute 'version' missing
       at /nix/store/nb3xkg0x8gf3hwajaszm37dzjikcahpc-source/pkgs/top-level/unixtools.nix:47:30:
           46|           inherit provider;
           47|           inherit (provider) version;
             |                              ^
           48|         }
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/447530
base-commit: 249c11a05037a4d0312daec87231201a5e482972
