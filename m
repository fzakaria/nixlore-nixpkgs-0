From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.hyprland-config: use Lua 5.5
Date: Tue, 06 Oct 2026 18:51:05 +0000
Message-ID: <570973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570973
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Select Lua 5.5 for the packaged Lua configuration reader and its tests. The pinned upstream [runner already recognizes lua5.5](https://github.com/BlueManCZ/hyprland-config/blob/83a898191054f11c3daaa99e24d49c7a83c6dd5a/src/hyprland_config/_lua/_read/_runner.py#L29-L41). `HYPRLAND_CONFIG_LUA` still takes precedence; dependency overrides now use `lua5_5`.

Related to #570322.

Built on x86_64-linux. The normal build passed 936 tests with one unrelated real-config skip; the upstream suite run against the installed module passed all 937 tests without skips. Clean-environment checks exercised `load_lua` without Lua on PATH, nested `dofile` and `require`, configuration entries, binds and event callbacks, and emitted/reloaded Lua calls. A Lua 5.4 environment override still worked. Reverse dependencies hyprland-state and hyprmod also built and passed their tests. Function-valued bind callbacks remain an upstream manual-conversion limitation under both versions.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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

Implementation assisted by Claude (Opus 5.5); PR description assisted by Codex (GPT-6.1-sol).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570973
base-commit: f70f4c12c49092738e0cee05510b1f48b84b202e
