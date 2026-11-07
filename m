From: "rachalaraj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-26.05] brave, brave-origin: fix Qt plugin path lookup
Date: Sat, 07 Nov 2026 18:21:49 +0000
Message-ID: <584626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584626
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #584621, which merged into `master` as `38d5bd0bc`.

## The bug

Brave is Chromium-based, but on KDE it uses a small piece of Qt so the "Use QT" appearance can follow Plasma. Qt finds plugins through `QT_PLUGIN_PATH`, but Brave's wrapper did not set it, so Qt could load plugins from the running session instead of Brave's own Qt.

Plugins must match the exact Qt version. Loading a plugin from a different Qt version can fail and abort the browser with SIGABRT, as reported in #578982.

## The fix

The wrapper now searches Brave's own Qt plugin folder first, so Qt loads matching plugins and the crash is gone. `qtbase` is already a dependency, so the default closure is unchanged.

The Plasma theme and Breeze style plugins are only needed for KDE theming and add about 700 MB, so they are behind `plasmaSupport ? false`. Setting `plasmaSupport = true` enables them.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin

- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).

`nix-build -A brave -A brave-origin` succeeds, both wrappers run, and both the default and `plasmaSupport = true` variants build on x86_64-linux.

/cc @bachp @jys1670 @swsammy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/584626
base-commit: f56f3f56a5c40546552a20eced88154eea1dff30
