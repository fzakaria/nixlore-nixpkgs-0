From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fityk: use Lua 5.5
Date: Wed, 14 Oct 2026 13:19:06 +0000
Message-ID: <574005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574005
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use Lua 5.5 for fityk's embedded scripting instead of Lua 5.2 with compatibility options. Part of #570322. fityk 1.3.2's configure rejects Lua 5.5, so this applies the upstream commit from wojdyr/fityk#64 that widens the version check. The patch can be dropped at the next release; the last one was in 2022.

Built on x86_64-linux and ran Lua scripts through `cfityk` and the GUI. Upstream's tests and sample scripts (`make check`, `make check-cfityk`) also pass through a local override, since the package keeps checks off.

User Lua scripts now run on plain Lua 5.5, so they may need updates for the Lua [5.3](https://www.lua.org/manual/5.3/manual.html#8), [5.4](https://www.lua.org/manual/5.4/manual.html#8) and [5.5](https://www.lua.org/manual/5.5/manual.html#8) incompatibilities, such as the removed `unpack`, `loadstring` and `math.pow`. Integers returned by fityk, such as `F:get_default_dataset()`, also become floats, so `F:execute("use @" .. F:get_default_dataset())` now sends `use @0.0` and fails with a syntax error; `string.format("use @%d", ...)` works. This comes from SWIG's Lua bindings, which push C integers as floats, so Lua 5.4 would behave the same.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/574005
base-commit: a84cdd9d8251e65894096c97ec286c98dd1290ed
