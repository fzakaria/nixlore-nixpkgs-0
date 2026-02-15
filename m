From: "zitongcharliedeng" <zitongcharliedeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] surge-xt: install desktop files and icons
Date: Sun, 15 Feb 2026 19:20:27 +0000
Message-ID: <490795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490795
X-GitHub-Login: zitongcharliedeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

The upstream source tree ships `.desktop` files and SVG icons in `scripts/installer_linux/assets/` but they were never installed by the derivation. This means the standalone application doesn't appear in application launchers.

This adds a `postInstall` phase (gated on `buildStandalone`) that:
- Installs `Surge-XT.desktop` and `Surge-XT-FX.desktop` from the source tree
- Patches their `Exec` paths from `/usr/bin` to the nix store path
- Installs scalable SVG icons (`surge-xt.svg`, `surge-xt-fx.svg`) into the hicolor icon theme

## Things done

- [x] Built on my machine and tested
- [x] Tested with `buildStandalone = false` (postInstall is skipped)
- [x] Checked formatting with `nixfmt`
- [x] This is a non-breaking addition (no rebuild of dependent packages)

cc @magnetophon @mrtnvgr

---
GitHub: https://github.com/NixOS/nixpkgs/pull/490795
base-commit: 38f36dd24fe8bc36f0b0aefd103c4a730538a6fc
