From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sat, 30 May 2026 16:46:27 +0000
Message-ID: <461881.r4395655101@nixpkgs.nixlore.dev>
In-Reply-To: <461881@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#pullrequestreview-4395655101
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Update: PolyMC now builds *and* runs on `aarch64-darwin`.** I worked through the full chain locally; the launcher GUI opens. The complete set of darwin changes:

1. Gate `qtwayland`/`qt6ct` to Linux (eval fix) — earlier suggestion.
2. Vendor Sparkle via `fetchurl` + `file://` (configure-time download is sandbox-blocked).
3. `postPatch`: force `INSTALL_BUNDLE=nodeps` (the APPLE branch hardcodes `full`, which bundles Qt plugins and breaks against nixpkgs Qt).
4. darwin `cmakeFlags`: blank the Sparkle feed + point the download at the vendored copy + install into `$out/Applications` — updated on the existing thread.

Verified: `polymc-unwrapped` + `polymc` eval clean on all 4 systems, build on `aarch64-darwin`, and the wrapped `PolyMC.app` binary runs (`--help`/GUI). Two things worth a maintainer's eye: the hardcoded Sparkle url/hash duplication (flagged inline), and some noisy `wrapQtAppsHook` `read error: Is a directory` warnings while it descends `Sparkle.framework` (cosmetic, build succeeds).
