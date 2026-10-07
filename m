From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ibus-engines.libpinyin: 1.16.5 -> 1.16.6, use Lua 5.5
Date: Wed, 07 Oct 2026 15:18:03 +0000
Message-ID: <571364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571364
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update ibus-libpinyin and move it from the generic Lua 5.2 input to Lua 5.5. 1.16.6 stops reassigning a for-loop variable in `lua/base.lua` ([9264c2f](https://github.com/libpinyin/ibus-libpinyin/commit/9264c2fdb731516f803ca66e84c6ec17ab1cfbf7)); 1.16.5's `base.lua` fails `luac -p` with Lua 5.5. The opencc 1.4 patch is dropped because it is part of this release.

Changes: [1.16.5...v1.16.6](https://github.com/libpinyin/ibus-libpinyin/compare/1.16.5...v1.16.6).

Related to #570322.

Built on x86_64-linux at both commits. Upstream's check suite passed in a temporary `doCheck` build, and a small C probe linked upstream's Lua plugin library, loaded the installed `base.lua` through `ibus_engine_plugin_load_lua_script` and got the expected result from `get_chinese_non_math_num` under Lua 5.5. A full IBus session was not tested.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/571364
base-commit: 04d982d60299afc0c70ff97d2174230f72f2beee
