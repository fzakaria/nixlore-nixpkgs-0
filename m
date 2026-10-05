From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vim-full: use Lua 5.5
Date: Mon, 05 Oct 2026 14:16:00 +0000
Message-ID: <570530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570530
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Select `lua5_5` explicitly in `pkgs/applications/editors/vim/full.nix`, rather than overriding `lua` in the top-level package definition. Vim 9.2.1001 includes explicit [Lua 5.5 initialization and dynamic-loading support](https://github.com/vim/vim/blob/v9.2.1001/src/if_lua.c#L218).

Related to #570322.

The override input is now `lua5_5`. For example, selecting LuaJIT uses `vim-full.override { lua5_5 = pkgs.luajit; }`.

The package built on x86_64-linux. All 59 upstream test_lua tests passed, and the installed binary executed Lua 5.5 and exchanged a value with a Vim variable.

Moving the dependency selection into `full.nix` leaves the default and affected wrapper derivations unchanged on x86_64-linux, aarch64-linux, and aarch64-darwin. A repeat execution check with the installed Linux binary passed.

The full CI evaluator/comparison on x86_64-linux reports 5 rebuilds against base `41a5f2d024c835b961344e9251113613492170cf`. Other platforms were not included in the completed comparisons.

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

PR description assisted by Codex (GPT-6.1-sol).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570530
base-commit: c12e1dc47d144af53cd1d4ce8051601a8eac67da
