From: "ejiektpobehuk" <ejiektpobehuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gitbutler-cli: init at 0.19.7
Date: Sat, 11 Apr 2026 20:50:23 +0000
Message-ID: <509081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509081
X-GitHub-Login: ejiektpobehuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the GitButler CLI `but` as a standalone package. The `but` binary is built from the same upstream monorepo as the gitbutler desktop app but packaged separately to keep dependencies minimal — the CLI doesn't need WebKitGTK, Node.js, pnpm, or turbo. And to enable updating them separatly when there are problems with one of the packages.

The `packaged-but-distribution` feature flag is enabled to disable the built-in self-updater.

There is a problem with version reporting inside the app:
```sh
$ /nix/store/8fipc5k61w542d23a42b3hvp98x6n5g8-gitbutler-cli-0.19.7/bin/but --version
but dev
```
Related:
- NixOS/nixpkgs#500438 — prior gitbutler-cli attempt by @Daholli (closed)
- NixOS/nixpkgs#506283 — bundled `but` into the desktop app update by @Mrmaxmeier (closed; superseded by NixOS/nixpkgs#499189)
- https://github.com/NixOS/nixpkgs/pull/506283#issuecomment-4183667699 encouraging a separate but CLI PR

I'm not sure if this is allowed but I've listed `gitbutler` maintainers as maintainers for the cli version.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/509081
base-commit: f28103dcf04baa363d15fb64d247f3fd5c8ed7c7
