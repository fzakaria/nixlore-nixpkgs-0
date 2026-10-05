From: "BohdanTkachenko" <BohdanTkachenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-hub: add darwin support
Date: Mon, 05 Oct 2026 00:15:24 +0000
Message-ID: <566473.c5985945420@nixpkgs.nixlore.dev>
In-Reply-To: <566473@nixpkgs.nixlore.dev>
References: <566473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566473#issuecomment-5985945420
X-GitHub-Login: BohdanTkachenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my previous analysis of this app on Linux I saw that it only disables auto-update when `APPIMAGE` env is unset, which is more like a platform-specific thing.

I also looked into `.dmg` and it does not seem like it has any flag to disable auto-update by default.

For both Linux and Mac it seems that the only real way to do so is to set `{ "autoCheckForUpdates": "false" }` in `app_storage.json` which IIUC is not something we could do on nixpkgs level properly.

That needs to come from a Home Manager module I guess.
