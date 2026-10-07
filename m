From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] luaPackages.luacheck: add versionCheckHook
Date: Wed, 07 Oct 2026 00:03:26 +0000
Message-ID: <571109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571109
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following up on [teto's suggestion in #571062](https://github.com/NixOS/nixpkgs/pull/571062#issuecomment-6027166164): this runs `luacheck --version` as an install check for every Lua package set, so a luacheck that builds but can't start, like 1.2.0 on Lua 5.5 before that fix, fails the build instead of reaching users.

The check matches the `Luacheck: 1.2.0` banner rather than the bare version. When luacheck crashes at startup, Lua's traceback prints a shortened store path (`....5-luacheck-1.2.0-1/share/...`) that contains the version, and the hook ignores the exit status. Against the crashing Lua 5.5 build, both the hook's default (`1.2.0-1`) and a bare `1.2.0` match pass; only the banner match fails.

Built `luacheck` for Lua 5.1, 5.2, 5.3, 5.4, 5.5 and LuaJIT on x86_64-linux, and each build runs the check. Building the Lua 5.5 variant without the backported patch now fails in the version check with the original `attempt to assign to const variable 'field_name'` error.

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

PR description assisted by Claude (Opus 5.5).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571109
base-commit: a0747b29430e8f75047ecb08d3883975d3f3689b
