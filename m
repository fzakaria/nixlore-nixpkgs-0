From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] authentik: 2025.6.4 -> 2025.8.3
Date: Thu, 18 Sep 2025 11:36:10 +0000
Message-ID: <444005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444005
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update turned out to be a bit difficult and bigger than expected. But in thee end it hopefully makes future updates a bit more straightforward.

There are some global changes needed:
- The `python-kadmin-rs` fix is the same as #443983. I extracted it into it's own PR, because it unbreaks at least the current `authentik` build, without waiting for this big update.
- `watchdog-gevent` was also broken ( [hydra job](https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.watchdog-gevent.x86_64-linux) ), but since there are no other dependents, there should be no need for a separate PR

The authentik update itself includes some noteworthy changes:
- `dramatiq` needs to be downgraded, because otherwise the mentioned error message appears
- The `web{site,ui}-deps` build is rewritten.

  The `web{site,ui}` package make use of workspace dependencies, which come with their own `node_modules` folders. Prior this rewrite, these were manually copied/moved to the "correct" place, but this was very fragile and basically changed with every update.

  Now, the `*-deps` builds collect all `node_modules` folders from the workspace and copy them to the output as-is. This includes some cross-package symlinks which are (temporarily) broken and therefore `dontCheckForBrokenSymlinks` needs to be set. These symlinks point to the correct destination again, after the `node_modules` folders are restored into the actual build directory.
- I removed the `clientapi` build, because the correct version is already installed by `npm` and this removes the need to manually move it to the correct place.

Fixes #440023

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/444005
base-commit: dcfec31546cb7676a5f18e80008e5c56af471925
