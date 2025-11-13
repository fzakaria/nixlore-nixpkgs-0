From: "WheelsForReals" <WheelsForReals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mpv: update wrapper to support multiple `--script` args
Date: Thu, 13 Nov 2025 02:04:29 +0000
Message-ID: <461114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461114
X-GitHub-Login: WheelsForReals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that `mpvScripts.thumbnail` was not properly loading thumbnails following https://github.com/NixOS/nixpkgs/pull/444931 and upon further investigation realized that there was no way to provide multiple `--script` args to the mpv wrapper without relying on bash's brace expansion. At least, I think this is how it was working before.

Based on my understanding, most mpv scripts use a single "main" script file and load/include other script files from within that main script. Some others, such as those that replace the OSC, might require multiple script files to be explicitly loaded because the scripts don't load each other.

This PR renames the `extraScripts` attr in `buildLua` derivations to `extraScriptsToCopy` since all it is used for is copying extra files to the end result folder. I then introduced a new attr called `extraScriptsToLoad` that is used to provide additional `--script` args to the mpv wrapper.

I have tested all of the scripts I touched and confirmed they work as expected. `mpvScripts.mpv-osc-tethys` and `mpvScripts.thumbnail` didn't have working thumbnail previews before these changes. `mpvScripts.quality-menu` with `oscSupport` enabled was also not properly applying the OSC changes and is now fixed.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/461114
base-commit: a0344ff99aac10f864bec5c53812b01119cea6e4
