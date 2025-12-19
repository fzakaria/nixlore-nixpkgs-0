From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] patchPpdFilesHook: fix path (and use `getExe'`)
Date: Fri, 19 Dec 2025 11:21:25 +0000
Message-ID: <472356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472356
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*   Fix a bug in `patchPpdFilesHook`: It looks for PPD files in the wrong directory (see also commit message).  I recognized that bug [while reviewing a pull request that utilizes `patchPpdFilesHook`](https://github.com/NixOS/nixpkgs/pull/468537#discussion_r2631877909).

*   Replace `${diffutils}/bin/cmp` with `getExe' diffutils "cmp"` in the test recipe.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `39dc238759bbc151d2c9e2506552c2c779d6a911`

### `x86_64-linux`

  :white_check_mark: 9 packages built:

- cups-drv-rastertosag-gdi
- cups-kyocera
- foomatic-db
- foomatic-db-ppds
- foomatic-db-ppds-withNonfreeDb
- lexmark-aex
- patchPpdFilesHook
- ptouch-driver
- samsung-unified-linux-driver

## More

I have build each package that got listed by `nixpkgs-review` (see above): They all use the directory `share/cups/model`.  So none of the packages *inside* nixpkgs is affected by the change, i.e., this pull request should cause no breakage.  It *might* -- however -- affect private packages that also use the (wrong) directory `share/ppds`.  I consider that risk to be very small.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/472356
base-commit: 007e6ccf11c5526e62b534f7360336b9b3b86e20
