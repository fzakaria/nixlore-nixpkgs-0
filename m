From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libwebp: Apply patch to fix behaviour on big-endian
Date: Sun, 28 Sep 2025 21:47:41 +0000
Message-ID: <447013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447013
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- ~~There are no tests in `libwebp` itself to catch this issue, the problem only showed itself once I got to building [`python3Packages.pillow`](https://github.com/python-pillow/Pillow/issues/8831) and ran its test suite. There *is* a separate project we could maybe add as a `passthru.tests` entry, but I haven't checked if that would've caught this.~~
  ~~https://chromium.googlesource.com/webm/libwebp-test-data~~
  Tried adding that project as a test, but it didn't end up catching this issue. I guess `python3Packages.pillow` is already in `passthru.tests` so that'll have to do…
- ~~I cannot report this to upstream's issue tracker, or submit the included fix to their Gerrit instance. I have sent this to their mailing list: https://groups.google.com/a/webmproject.org/g/webp-discuss/c/wvBsO8n8BKA~~
  ~~If they don't pick up the issue & fix from there, then I would greatly appreciate if anyone else can find the time and energy to open an issue, sign the CLA & submit the patch for me.~~
  See https://github.com/NixOS/nixpkgs/pull/447013#issuecomment-3348061016

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] powerpc64-linux (Native)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/447013
base-commit: 28b7ac2382f89fad4165dc5930d983274f15ed88
