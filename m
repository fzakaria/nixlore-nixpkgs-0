From: "rachalaraj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] brave, brave-origin: fix Qt plugin path lookup
Date: Sat, 07 Nov 2026 18:19:08 +0000
Message-ID: <584621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584621
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the crash reported in #578982.

## The bug

Brave is Chromium-based, but on KDE it uses a small piece of Qt so the "Use QT" appearance can follow Plasma. Qt finds plugins through `QT_PLUGIN_PATH`, but Brave's wrapper did not set it, so Qt could load plugins from the running session instead of Brave's own Qt.

Plugins must match the exact Qt version. In #578982 the session had Qt 6.11 plugins while Brave was built with Qt 6.12. Loading the mismatched Wayland plugin failed and aborted the browser with SIGABRT.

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
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).

/cc @bachp @jys1670 @swsammy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/584621
base-commit: d0265858b595557a0bf2e93ff37a708ce7f7cf2f
