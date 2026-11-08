From: "arturaz" <arturaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] moonlight-qt: disable the QML disk cache
Date: Sun, 08 Nov 2026 21:05:00 +0000
Message-ID: <585113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585113
X-GitHub-Login: arturaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sets `QML_DISABLE_DISK_CACHE=1` in Moonlight's Qt wrapper.

Moonlight's QML is compiled into the binary as Qt resources (`qrc:/`), which qtdeclarative's `dont-cache-nix-store-paths.patch` doesn't cover. Their disk cache entries in `~/.cache/Moonlight Game Streaming Project/Moonlight/qmlcache/` look current across versions, so after updating from 6.1.0, 6.2.0 ran 6.1.0's QML and hung at "Starting Desktop..." (`StreamSegue.qml:135: TypeError: Cannot call method 'connect' of undefined`). Upstream's Flatpak disables the cache the same way (moonlight-stream/moonlight-qt#2029). Details are in the issue.

Fixes #585085

Tested on x86_64-linux: the wrapper sets the variable, and with it Moonlight writes no `qmlcache`. With the same wrapper (applied on top of the package), 6.2.0 streams again from a Sunshine host on NixOS 26.05.

AI disclosure: Claude Code (Claude Opus 5.5) helped track down the cause and wrote this change, its commit message, this description and #585085. I reviewed them and tested the result.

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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585113
base-commit: 9bf2e2e3386b279b8e6a12033c601a612eb6678f
