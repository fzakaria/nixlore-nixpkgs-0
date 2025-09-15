From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: update AppArmor policies
Date: Mon, 15 Sep 2025 19:00:16 +0000
Message-ID: <443245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443245
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The AppArmor policies in nixpkgs do not follow some recommended conventions.
This PR changes the AppArmor policies to consistently do the following:

1. include ABI version `abi <abi/4.0>,`
2. include `<tunables/global>` at toplevel and `<abstractions/base>` at the start of a profile
3. conditionally include the corresponding `<local/*>` file at the end of a profile
4. use the `profile` keyword ([as recommended by the docs](https://gitlab.com/apparmor/apparmor/-/wikis/QuickProfileLanguage#profiles))
5. write file rules with the pathname first ([as recommended by the docs](https://gitlab.com/apparmor/apparmor/-/wikis/QuickProfileLanguage#file-rules)).

Changes 2 and 3 are the most important to allow customization.
For example, the `miniflux` AppArmor policy did not include the `/run/credentials/miniflux.service/*` path, and I wanted to pass one of the files via systemd credentials. Because the AppArmor profile did not have a `include if exists <local/bin.miniflux>` line, I could not extend the profile and had to `lib.mkOverride` the policy file.

The other changes are meant to keep the nixpkgs policies in-line with the policies found in the apparmor project.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/443245
base-commit: 7e536d6da604b019f9c6ff882d97ab96139359cc
