From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doublecmd: use Lua 5.5
Date: Mon, 05 Oct 2026 19:38:00 +0000
Message-ID: <570599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570599
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch Double Commander from the generic Lua 5.2 input to `lua5_5`, which 1.2.9 [supports](https://doublecmd.github.io/doc/en/lua.html#dllrequired), and point its default Lua library at the packaged `%COMMANDER_PATH%/liblua.so` symlink. The upstream default, `liblua5.1.so.0`, is not provided by the package, so Lua scripts and content plugins failed to load. The default avoids a store path because Double Commander saves it into the user's profile.

Existing profiles keep their saved library path. Users with the old `liblua5.1.so.0` value can set *Lua library file to use* under Configuration > Options > Plugins to `%COMMANDER_PATH%/liblua.so`.

Verified on x86_64-linux from a fresh profile: a script run through `cm_ExecuteScript` loaded Lua 5.5, called Double Commander's Lua APIs, and read fields from the shipped `textlinewdx` and `descriptionwdx` content plugins. The unchanged package fails the same script with `Problem loading Lua library file "liblua5.1.so.0"`. Also built on aarch64-linux.

Related to #570322.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

PR description assisted by Codex (GPT-6.1-sol) and Claude Code (Claude Opus 5.5).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570599
base-commit: 65e49e876e46a4aff0171b18193192c6834d8e60
