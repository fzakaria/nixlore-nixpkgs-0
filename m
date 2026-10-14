From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] z-lua: use Lua 5.5
Date: Wed, 14 Oct 2026 13:19:11 +0000
Message-ID: <574007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574007
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use Lua 5.5 for z-lua instead of Lua 5.2, and build the wrapper's `LUA_CPATH` with `getLuaCPath` instead of the hard-coded `lib/lua/5.2/lfs.so` path. Part of #570322. 1.8.25 already includes upstream's fix for Lua 5.5's read-only for-loop variables (skywind3000/z.lua@e1eb7a2).

Built on x86_64-linux and ran the wrapped `z.lua` side by side with the Lua 5.2 build (`--add`, `-l`, `-e`, rank aging, and `--init` for bash, zsh and fish), and checked that the wrapper loads `lfs`.

After rank aging, whole-number ranks are now written to the data file as `9.0` instead of `9`. `z -l` output is unchanged, and the Lua 5.2 and 5.5 builds read each other's data files.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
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
GitHub: https://github.com/NixOS/nixpkgs/pull/574007
base-commit: a84cdd9d8251e65894096c97ec286c98dd1290ed
