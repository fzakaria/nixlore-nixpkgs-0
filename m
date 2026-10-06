From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kakounePlugins.quickscope-kak: use Lua 5.5
Date: Tue, 06 Oct 2026 18:51:13 +0000
Message-ID: <570976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570976
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pin Quickscope's installed interpreter call to Lua 5.5. The previous rewrite lived in `installPhase`, which [buildKakounePlugin replaces](https://github.com/NixOS/nixpkgs/blob/494e9de5254484a9b0bf112191e50579b4829569/pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix), so the installed plugin still depended on PATH `lua`. Move the rewrite to the builder's `postInstall` hook. The pinned [upstream script](https://git.sr.ht/~voroskoi/quickscope.kak/tree/v1.0.0/item/quickscope.lua) uses the standard UTF-8 library; upstream does not explicitly declare Lua 5.5 support.

Related to #570322.

Built on x86_64-linux. All 27 script output/error comparisons matched Lua 5.3 and 5.5, including UTF-8 and malformed-input cases. Five real Kakoune terminal tests matched highlighting and ranges against a working Lua 5.3 baseline. The installed candidate works without Lua on PATH and ignores a different PATH Lua; the unchanged plugin fails without PATH Lua. Existing backwards-mode multibyte-character quirks reproduce on both versions. Other platforms were not tested.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/570976
base-commit: f70f4c12c49092738e0cee05510b1f48b84b202e
