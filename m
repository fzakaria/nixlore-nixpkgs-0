From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] zen-browser: init at 1.19.5b
Date: Wed, 04 Mar 2026 19:03:49 +0000
Message-ID: <496647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496647
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## What does this PR implement
Hello there, this PR adds the **Zen Browser** to nixpkgs. It should fix most of the technical issues with the older PRs and uses the more modern `buildMozillaMach` to build the package. Looking at upstream keeping up with security updates, it seems fine now. Surfer is no longer needed as all changes are being applied manually and it's also not used for the build anymore. The implementation is probably not perfect so if you have any suggestion on how to improve it, just leave a comment.

## Some things that still need work
- [x] ~~Adding the Firefox tests does work if the inputs of zen-browser have `...` in them as `cfg` might be supplied. I don't know if this is fine for packages under by-name so I won't implement them for now. The test work and get built successfully though.~~
- [x] ~~The package should work on Darwin but might need some small tweaking. Help with that would be appreciated.~~
- [x] The package version is currently not set correctly so it uses the default Firefox version (e.g. `149.0`) instead of the value set in `packageVersion`.
- [ ] While I did my best ensuring that all features work there might still be some things that don't do as intended. If you find any issues, just post them here.
- [ ] This package still needs at least one active committer on the maintainer list to get merged into nixpkgs. If anyone is interested in that, just let me know.

## Future work
Implementing a NixOS module that extends the Firefox module with the configuration options of **Zen** is probably something a lot of people would want.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/496647
base-commit: c958de09db442b907639d0733f92e20c2bb1cbd8
