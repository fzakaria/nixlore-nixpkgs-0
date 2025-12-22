From: "NicoWeio" <NicoWeio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/thunderbird: add languagePacks config
Date: Mon, 22 Dec 2025 00:37:51 +0000
Message-ID: <473129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473129
X-GitHub-Login: NicoWeio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In analogy to https://github.com/NixOS/nixpkgs/pull/206698/, I added a `languagePacks` option to Thunderbird to make it easier to set it up in another language without any manual intervention.
It would look something like this:
```nix
programs.thunderbird = {
  enable = true;
  languagePacks = [ "de" ];
  preferences = {
    "intl.locale.requested" = "de";
  };
};
```
This doesn't resolve the underlying issue #46569 that `i18n.defaultLocale` is not respected, but I imagine one _could_ adopt something like the above code accessing the aforementioned `i18n.defaultLocale` into nixpkgs. I'm not sure if this is the _correct_ way, though, as I'm too unfamiliar with Firefox/Thunderbird packaging. What I can say is that [on Arch](https://archlinux.org/packages/extra/x86_64/thunderbird-i18n-de/), the language packs go into `usr/lib/thunderbird/extensions/langpack-de@thunderbird.mozilla.org.xpi`, for example. My Arch system lists this language pack as explicitly installed, by the way; no idea how that came to be.

I hope this PR is actionable enough. As this is my first contribution to nixpkgs, any feedback would be very much appreciated!
I'll try running the tests in the coming days, though it'd be nice to know beforehand if this would even be considered.

Full disclosure: This _is_ vibe-coded, but tested and cross-checked with https://github.com/NixOS/nixpkgs/pull/206698/ as well as the current [list of packs](https://releases.mozilla.org/pub/thunderbird/releases/145.0/linux-x86_64/xpi/).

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

## Maintainer pings
@booxter @lovesegfault @nbp @vcunat

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/473129
base-commit: 13047f59f4e0766f4ea8b0135e86c88f3af04455
