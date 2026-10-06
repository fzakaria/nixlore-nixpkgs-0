From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] luaPackages.luacheck: fix startup with Lua 5.5
Date: Tue, 06 Oct 2026 21:38:24 +0000
Message-ID: <571062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571062
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lua 5.5 makes for-loop control variables read-only, so luacheck 1.2.0 exits at startup on Lua 5.5 with `standards.lua:134: attempt to assign to const variable 'field_name'`. This backports the upstream fix (lunarmodules/luacheck@eea104d82fa66f27df2a7d900b3c271a6ca122ac), which is on master but not in a release yet. We can carry the patch until the next luacheck release and drop it then.

Related to #570322: `writers.writeLua` and `nelua` need a working luacheck before they can move off Lua 5.2.

Built on x86_64-linux. Without the patch `lua55Packages.luacheck` fails at startup; with it, `luacheck --version` works and a sample file produces identical warnings on Lua 5.1, 5.2, 5.4, 5.5 and LuaJIT.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/571062
base-commit: 962a44638a4a372061c4279a0e71dc2cf55abcfb
