From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] luaPackages.lgi: support Lua 5.4 and 5.5
Date: Tue, 06 Oct 2026 21:38:29 +0000
Message-ID: <571064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571064
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lgi 0.9.2 (2017) is still the latest release. It doesn't compile against Lua 5.4 because `lua_resume()` gained an argument, and on Lua 5.5 its Lua code assigns to for-loop control variables, which are now read-only. Both are fixed upstream (lgi-devs/lgi#249, lgi-devs/lgi#359) but not released, so this backports the two commits on top of 0.9.2 and removes the 5.4+ broken marker. The patches can go with the next lgi release.

Related to #570322.

Built for Lua 5.1, 5.2, 5.3, 5.4, 5.5 and LuaJIT on x86_64-linux. On each, a script loads `lgi` and Gtk 3, constructs an object from properties, round-trips `GObject.Value`s, appends to a `Gtk.ListStore`, and runs a GLib main-loop callback. Without the 5.5 patch, Lua 5.5 fails to load `lgi.component`.

`televido` fails in nixpkgs-review, but it fails the same way on master without this change (`data/meson.build:57:6: ERROR: File /build/source/data does not exist`).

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

PR description assisted by Claude (Opus 5.5).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571064
base-commit: 41b1a256f8be2a17539c3ffe8c9191d0a611b70d
