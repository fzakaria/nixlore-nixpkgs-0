From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.fb-re2: drop
Date: Sat, 18 Oct 2025 15:57:48 +0000
Message-ID: <453259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453259
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't urgent at all so we should get approval from ivan (from python3Packages.fb-re2.meta.maintainers) I think

- - -

fb-re2 is unmaintained. https://github.com/facebook/pyre2 hasn't had a commit in about 6 years. Move the only remaining user in Nixpkgs, namely Mercurial, to google-re2.

This unblocks a full Musl build of Nix, the tests of which depend on mercurial, which depended on fb-re2, which is broken on Musl due to some type shenanigans, see: https://github.com/facebook/pyre2/pull/28 but I don't expect this PR to go anywhere since it's unmaintained...

Mercurial seems fine with google-re2:
```console
$ hg debuginstall
[...]
checking "re2" regexp engine (available)
[...]
```
and, although seemingly not documented, has checks in the code for google-re2/fb-re2 compatibility, so this should be a supported configuration.

@ivan: Are you still maintaining fb-re2? You seem to have added it for grab-site, which isn't in Nixpkgs now, and also grab-site has moved to google-re2 so that's not used anymore https://github.com/ArchiveTeam/grab-site/pull/240

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [X] aarch64-linux (mercurial)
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
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/453259
base-commit: ed74ae96744a0994a8af1298653ff132a6ca906b
