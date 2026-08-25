From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.pyopenjtalk-plus: init at 0.4.1.post9, enable japanese support on piper-tts
Date: Tue, 25 Aug 2026 13:08:05 +0000
Message-ID: <556403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556403
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

* init pyopenjtalk-plus, which is a fork of the already packaged pyopenjtalk. I'm doing this because I want to:
* enable Japanese support on piper-tts, which was so far disabled because of the missing pyopenjtalk-plus
* (removed unnecessary broken marker from sudachipy — Python 3.14 support came with the latest release, required for pyopenjtalk-plus)

The pyopenjtalk-plus build is different enough from its original that I think keeping those as one package with overrides would cause unreasonable headaches.

Overall, I'm not totally sure it's necessary to use pyopenjtalk-plus to get good Japanese support out of piper-tts. I've tried passing the existing pyopenjtalk, and to my ears there's no relevant difference in the outputs. I'm not a native speaker though.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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
- [x] Follows the [automation/AI policy].

LLM Disclosure: The code in this PR is partially written with dirge 0.24 invoking qwen3.8:27B, with some additional research done by muse-glimmer. Prose and that awful postInstall hook are written by me.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 556403`
Commit: `6c71b31d15fd3ab61c35797bb05c81e5f21b659c`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- local-ai

  :white_check_mark: 11 packages built:

- calibre
- convertx
- piper-tts
- python313Packages.pyopenjtalk-plus
- python314Packages.pyopenjtalk-plus
- python314Packages.sudachidict-core
- python314Packages.sudachidict-full
- python314Packages.sudachidict-small
- python314Packages.sudachipy
- unbook
- wyoming-piper

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/556403
base-commit: 99b0af39a0ff8239eedfb2d6b636e91b3795cf97
