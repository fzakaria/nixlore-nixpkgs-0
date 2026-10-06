From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mpvScripts.mpv-webm: build with Lua 5.5 MoonScript
Date: Tue, 06 Oct 2026 18:51:08 +0000
Message-ID: <570974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570974
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the Lua 5.5 MoonScript package set for the build-time compiler. Upstream's [Makefile](https://github.com/ekisu/mpv-webm/blob/395a5835909df26b556b4e929498d93f95638270/Makefile#L30-L66) generates Lua source and configuration, not bytecode. This does not change mpv's embedded interpreter or the script's runtime Lua version. Package-set overrides now use `lua55Packages`.

Related to #570322.

Built on x86_64-linux. Installed `webm.lua` and generated `webm.conf` are byte-identical to the Lua 5.2 build. Lua 5.5 LPeg and LuaFileSystem load in the compiler host. The upstream 46-test integration suite produced identical results for both outputs, with one upstream audio-fixture skip, exercising real mpv UI interaction and video encodes. The script-name passthru test passed. Upstream does not declare 5.5 support for the compiler host; compatibility here is supported by output comparison and execution tests, not such a declaration.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/570974
base-commit: f70f4c12c49092738e0cee05510b1f48b84b202e
