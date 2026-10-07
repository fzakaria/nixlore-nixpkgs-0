From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] corsix-th: 0.69.2 -> 0.70.1, use Lua 5.5
Date: Wed, 07 Oct 2026 15:18:50 +0000
Message-ID: <571365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571365
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update CorsixTH and move it from the generic Lua 5.2 input to Lua 5.5, which 0.70.0 supports ([CorsixTH#3184](https://github.com/CorsixTH/CorsixTH/pull/3184)).

0.70 adds optional MIDI device output via RtMidi, on by default upstream. I kept it off: RtMidi's CMake package requires ALSA, which our `rtmidi` doesn't propagate, so enabling it is a separate change. 0.70 also links zlib and libpng directly, so they are now listed instead of coming in through freetype.

Changelogs: [0.70.0](https://github.com/CorsixTH/CorsixTH/releases/tag/v0.70.0), [0.70.1](https://github.com/CorsixTH/CorsixTH/releases/tag/v0.70.1).

Related to #570322.

Built on x86_64-linux at both commits. Upstream's busted suite (`CorsixTH/Luatest`) passed 63 tests under Lua 5.5. Started under Xvfb without game data, the game log reports `Lua 5.5 run with api version 2717`, the same behavior as 0.69.2 on Lua 5.2. Not tested with the original game data or on Darwin (the darwin patch still applies).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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

PR description assisted by Claude Code (Claude Opus 5.5).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571365
base-commit: f4340ee02367a68688da6f728ebacb2ae10154bd
