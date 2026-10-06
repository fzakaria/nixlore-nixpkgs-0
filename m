From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xournalpp: use Lua 5.5
Date: Tue, 06 Oct 2026 01:58:11 +0000
Message-ID: <570707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570707
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Select Lua 5.5 for the existing optional plugin dependency. Upstream [made its default plugins compatible with Lua 5.5 in 1.3.4](https://github.com/xournalpp/xournalpp/blob/v1.3.8/CHANGELOG.md#134), through [#7306](https://github.com/xournalpp/xournalpp/pull/7306); the packaged 1.3.8 includes that support.

Related to #570322. `withLua` is unchanged, and custom interpreter overrides now use `lua5_5`.

Built on x86_64-linux and confirmed linkage to Lua 5.5.1. In an isolated GUI session, an embedded version assertion passed and the unchanged bundled [Example plugin](https://github.com/xournalpp/xournalpp/blob/v1.3.8/plugins/Example/main.lua) registered its menu, opened the native Test123 dialog, and received both Yes and No results back through its Lua callback. The session used `--disable-audio`; audio functionality was not tested. `withLua=false` was evaluated for dependency removal, not built. Arbitrary user plugins were not tested.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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

PR description assisted by Codex (GPT-6.1-sol).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570707
base-commit: 1a4a2cfed97c08c551ccfb891008adbb95b19f5b
