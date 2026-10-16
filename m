From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] luaPackages.cqueues: install for the selected Lua interpreter
Date: Fri, 16 Oct 2026 14:20:16 +0000
Message-ID: <574857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574857
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Match cqueues' install target and Lua path variables to the package interpreter, alongside the existing build-target rewrite. With a Lua 5.5-selected rockspec, leaving `install5.5` unchanged builds successfully but installs a module missing compatibility symbols on Lua 5.1, Lua 5.2 and LuaJIT. Also align `disabled` with the Lua 5.1 through 5.5 range already used by the rewritten rockspec.

Part of https://github.com/NixOS/nixpkgs/issues/570322. This does not change the selected cqueues release/rockspec or switch the generator interpreter.

On x86_64-linux, both the current and Lua 5.5-selected rockspecs passed builds and module/socket-module loading, coroutine scheduling, sleep and event-loop checks on Lua 5.1 through 5.5 and LuaJIT: 12 builds and 12 runtime checks. The original Lua 5.5-selected variant's load failures were reproduced on 5.1, 5.2 and LuaJIT. Network traffic, TLS and DNS were not tested.

Assisted by Codex (GPT-6.1 Sol). Verification used local Python/Lua smoke probes with explicit interpreter and module paths.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574857
base-commit: 97a77c7a01964a83a8b90e98e44cb4acf3476b63
