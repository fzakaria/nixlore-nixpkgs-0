From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] treewide: fix build with newer nodejs versions by bumping yauzl
Date: Sun, 28 Jun 2026 12:55:07 +0000
Message-ID: <536292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536292
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: https://github.com/electron/forge/issues/4277
Related: https://github.com/electron/electron/issues/51619

Closes: https://github.com/NixOS/nixpkgs/issues/535206
Closes: https://github.com/NixOS/nixpkgs/issues/536357

NodeJS updated to v24.16 in the recent staging-next merge.
However, it broke the `extract-zip` package in a way that makes `electron-packager` lock up and not do anything.
There was a fix released for the `yauzl` dependency of `extract-zip`, which seems to fix the issue.

There are not too many packages that use `electron-packager` / `electron-forge`, most of them use `electron-builder`, which is not broken.

In theory, I fixed all the packages that were broken.

`kando`, `sieve-editor-gui` and `affine` would also need this fix, but they are still stuck on nodejs_22. Hopefully, when they update, it's not gonna be too hard for them to discover that this patch is needed.

`webeep-sync` and `musicfree-desktop` probably don't need it because they just manually install the needed files instead of relying on electron-packager.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/536292
base-commit: cd57ee8dd9b55711e91831aafc4aabed1bbf0eef
