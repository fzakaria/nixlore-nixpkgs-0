From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP: synergy: 1.14.6.19-stable -> 1.20.0
Date: Wed, 04 Feb 2026 00:55:53 +0000
Message-ID: <486784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486784
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build of `synergy` currently fails on my machine -- from the looks of it simply a missing include for <cstdint>, likely due to a compiler update:
```
/build/source/src/lib/server/InputFilter.cpp: In member function 'virtual String InputFilter::KeystrokeAction::format() const':
/build/source/src/lib/server/InputFilter.cpp:581:63: error: 'SIZE_MAX' was not declared in this scope
  581 |                             strnlen(m_keyInfo->m_screens + 1, SIZE_MAX) - 1,
      |                                                               ^~~~~~~~
/build/source/src/lib/server/InputFilter.cpp:29:1: note: 'SIZE_MAX' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
   28 | #include <cstring>
  +++ |+#include <cstdint>
   29 |
```
...but since I saw there's currently a version 1.20.0 out, I thought I'd see if I am able to build the newest version instead of simply patching in the missing include.

@talyz:

I got it to build and the unit tests to pass, but I still wanted to check with you whether it's even a wise idea to upgrade the package. From what I can see, much about the repository has changed.

- The version is now simply labeled 1.20.0 (without any `-stable` suffix)
- The repo now pulls in a submodule via SSH (which doesn't work with Nix, so I had to resort to fetch it separately; is there a better way to do that?)
- The program now pulls in `tomlplusplus`, which signals (potential) breaking changes in the config format
- The binaries have been renamed: `bin/{synergyc,synergys,synergyd,syntool}` -> `bin/{synergy,synergy-server,synergy-client,synergy-legacy}`
- It also pulls in `libtiff` for some reason, which adds a couple of other new dependencies

So although this is still a 1.x version, I'm pretty sure this needs at least further changes to the NixOS modules for synergy. At the same time, the releases page on GitHub ([the changelog is gone in newer revisions](https://github.com/symless/synergy/commit/2cf9da5ad5c2669d4442a33fc6c0f2b28476951c)) isn't all that helpful in identifying any other breaking changes. I'm aware that an upgrade to Synergy 3 isn't really feasible currently, but how do you think Synergy 1.x should be treated in Nixpkgs going forward?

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/486784
base-commit: af3bea6788bfd4a834adedbf76012cd0cea37f11
