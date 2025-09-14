From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nextcloud: build from source
Date: Sun, 14 Sep 2025 13:49:12 +0000
Message-ID: <442910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaces https://github.com/NixOS/nixpkgs/pull/354035

Instead of trying to comes as close as possible to the official release tarballs, I tried to build a minimal working version instead. The official release tarballs apparently contain quite some junk that doesn't belong there (e.g. README.md and vendor-bin for shipped apps which is not useful for admins or end users). I also didn't include the composer.json, composer.lock, package.json and package-lock.json files, as they are not necessary at runtime. I'm actually not sure why they are included, but as long as Nextcloud works correctly I would just skip them. Also there are a bunch of license files I skipped, as it should just be enough to have them in the source and not in the output.

One major difference to the official release tarballs is that all files necessary for the integrity check are not there, since those are signed with a private key and are not reproducible. Given that the integrity check has been disabled in NixOS a few months ago, it shouldn't really matter.

There are probably still some issues and I haven't done any user testing so far, as I wanted to gather feedback on everything first. Adding some missing files in the build process should be a trivial fix.

One downside of this approach is that updating all the hashes takes a lot of time, but I don't think there is a way around that. It just takes a bit of time :woman_shrugging:

TODOs:
- [ ] Add documentation
- [ ] Test that all apps work: Probably impossible to achieve, but it should be tried at least

Potential TODOs:
- [ ] Build and include the [updater](https://github.com/nextcloud/updater): It's not used within NixOS, since the updates are done via the nix store, however it might still be useful to come closer to the official release tarballs.
- [ ] Run `make latexpdf` in the documentation like the official release tarballs: It contains the same user manual, but just looks a bit nicer. I looked into it, but got stuck early on some font issues and decided to postpone it for now.
- [ ] Restructure everything so that it's possible to patch the server (including JS) and shipped apps
- [ ] Probably something I forgot already

I definitely didn't spent way too much time on this and had to fight a lot with npm /s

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
GitHub: https://github.com/NixOS/nixpkgs/pull/442910
base-commit: 97cdea5b4295b3998c36a6485d891a9f1a453d06
