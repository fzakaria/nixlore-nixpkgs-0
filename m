From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] joplin-desktop: 3.4.12 -> 3.5.12, unpin electron
Date: Thu, 15 Jan 2026 20:06:57 +0000
Message-ID: <480462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480462
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Changelog](https://github.com/laurent22/joplin/blob/063dc46f50fd5a44a74725f59ce0a12bae23e397/readme/about/changelog/desktop.md#v3512---2026-01-17t142033z)

The update script now uses nurl, as nix-prefetch broke for some reason.

Electron is unpinned (currently used version is also going EOL! #483957), as upstream now aims to use up to date versions.

Apparently, one of the bundled plugins (joplin-plugin-freehand-drawing) is now being pulled from npm instead of via that janky `git pull` + `npm build` joplin does (which is why buildPlugin.nix exists).

I've changed the update script to handle this change, so that the current build approach should keep working.

~~Unfortunately, it's still broken because yarn tries to build joplin-plugin-freehand-drawing as a dependency, which errors (`fatal: not in a git directory`), even with `gitMinimal` added to nativeBuildInputs.~~

~~So either this needs to be prevented from being built, or fixed (and in that case, dropped from the buildPlugin.nix approach).~~

Edit: fixed and it builds fine now. However, building the one remaining default plugin can (and should IMO) be simplified.

Edit: did that now. I kept the generic `defaultPlugins` attr, it could be used to declaratively add plugins via an override, if one wants that.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/480462
base-commit: 6095dea7effce30283dd75e4fb75100be70f9ff7
