From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/drupal: change state directory modules and themes symlinks
Date: Fri, 10 Apr 2026 19:51:50 +0000
Message-ID: <508729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508729
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is one half bugfix and one half improvement. it changes the location of where two symlinks in user space connect to the Drupal package in `/nix/store`.

**The Bugfix Part**
The symlinks in the drupal package in `/nix/store` were not being placed in the proper location with respect to the web root, if one is provided via the new `webRoot` option.

Users who implement the `webRoot` option would have seen the symlinks appear in the project root instead of the webroot, which, although supported by Drupal, is not the expected location.

**The Improvement Part**
Now, symlinks for the `modules` and `themes` directories are placed placed in the existing `modules` and `themes` directories with respect to the webroot. Furthermore, the directory names that end up in those directories are prefixed with `nixos-`.

The old behavior would have seen paths like this:
`/nix/store/<package hash>-drupal/sites/php/<pname>/web/modules/modules`

The new behavior now makes `modules` and `themes` paths like this:
`/nix/store/<package hash>-drupal/sites/php/<pname>/web/modules/nixos-modules`

The nested directory structure is supported by drupal, so this will work for the same reason that the `modules/contrib` and `modules/custom` pattern works, and is now a widely accepted pattern.

This will help signal to users that their nixos-specific modules are living in a and are being linked from a specific, understood space.

Although not a huge change, it will make it easier for site builders to understand where certain modules are coming from.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/508729
base-commit: 9db50b3c58703d84579de2fdf61e5683337c101e
