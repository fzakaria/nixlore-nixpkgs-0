From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/drupal: synchronize config sync yamls from src into drupal state dir
Date: Thu, 09 Apr 2026 20:45:48 +0000
Message-ID: <508427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508427
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar to the previous work done on the `/sites` directory (https://github.com/NixOS/nixpkgs/pull/506644), this PR focuses on making it possible to populate and synchronize the contents of the `config/sync` directory between the package source code and the NixOS state directory.

During runtime, Drupal looks into the `config/sync` directory (often located at that location in the project root) in order see if it has database changes that it needs to import or export. This is pretty similar to how both Ruby on Rails and Django think of "migrations" as being database changes that you can save as code. Admins can choose to export the current database configuration into this directory at any time if there was a qualifying change on the nixos-based Drupal instance. Admins are then responsible for taking the changes to that directory and committing them to source code by some means.

However, what was lacking was a tool to synchronize incoming config changes from a custom package into the already existing nixos-based Drupal instance.

This PR addresses that by optionally creating a new derivation to store the contents of `config` (only when the new `configRoot` option has a value), and then an already existing systemd service uses rsync to place those new config yamls into the directory identified by the `configSyncDir` option.

I've also tried to be mindful of presrving all of the contents of the `config` directory from the upstream package. This makes it ideal for use with tools like the[ Config Split module](https://www.drupal.org/project/config_split) where it's a common convention to place different conditional configuration splits in directories along `config/sync`, like `config/local`, `config/dev`, and `config/live`.

This also solves https://github.com/NixOS/nixpkgs/issues/508028

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/508427
base-commit: 93b719e82d8c5c0285cb1b87f190f2d367fc6e05
