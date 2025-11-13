From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] ytui-music: 2.0.0-rc1 -> 2.0.0-rc1-unstable-2025-03-03 after unbreak
Date: Thu, 13 Nov 2025 16:38:37 +0000
Message-ID: <461301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461301
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Vendoring https://github.com/sudipghimire533/ytui-music/pull/57 is a part of following issues
  * #459759
  * ZHF: #457852
* Using unstable version appears to fix https://github.com/NixOS/nixpkgs/issues/258033#issuecomment-1740903937
  Diff: https://github.com/sudipghimire533/ytui-music/compare/d505c018fa4b093dbd76aaadcccec289b071a989...b90293d226f6fc27835372f145e55d385112768b
* However, I still see a `Fetch error` in the TUI, even after setting up another instance in `~/.config/ytui_music/config.json`.
  It seems another known issue: https://github.com/sudipghimire533/ytui-music/issues/43
```console
> hydra-check ytui-music
Build Status for nixpkgs.ytui-music.x86_64-linux on jobset nixos/trunk-combined
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.ytui-music.x86_64-linux
✖ (Failed)     ytui-music-2.0.0-rc1  2025-11-11  https://hydra.nixos.org/build/312863330
⏹ (Cancelled)  ytui-music-2.0.0-rc1  2025-11-01  https://hydra.nixos.org/build/311487904
✖ (Failed)     ytui-music-2.0.0-rc1  2025-10-29  https://hydra.nixos.org/build/311417638
⏹ (Cancelled)  ytui-music-2.0.0-rc1  2025-10-28  https://hydra.nixos.org/build/311370918
✖ (Failed)     ytui-music-2.0.0-rc1  2025-10-25  https://hydra.nixos.org/build/311269463
✖ (Failed)     ytui-music-2.0.0-rc1  2025-10-21  https://hydra.nixos.org/build/310506864
✖ (Failed)     ytui-music-2.0.0-rc1  2025-10-19  https://hydra.nixos.org/build/310279473
✖ (Failed)     ytui-music-2.0.0-rc1  2025-10-10  https://hydra.nixos.org/build/308945479
✖ (Failed)     ytui-music-2.0.0-rc1  2025-09-29  https://hydra.nixos.org/build/308439137
✖ (Failed)     ytui-music-2.0.0-rc1  2025-09-25  https://hydra.nixos.org/build/308275700
```
## Things done

After this change
```console
> uname -rm
6.12.56 x86_64

> nix run .#ytui-music -- run
```
https://github.com/user-attachments/assets/42afafd7-3c4c-4371-9f0b-d2ac2d27491e

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin # sandbox should be relaxed
  - [x] aarch64-darwin # sandbox should be relaxed
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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

cc: @kashw2

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/461301
base-commit: ef9b15051823ae3a8c971c252710bbeb614a74fc
