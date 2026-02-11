From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Wed, 11 Feb 2026 16:43:22 +0000
Message-ID: <487711.rc2794336418@nixpkgs.nixlore.dev>
In-Reply-To: <487711.patch.a84cf49a7a27@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.patch.a84cf49a7a27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r2794336418
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/hooks/electron-wrap-hook.sh b/pkgs/development/tools/electron/hooks/electron-wrap-hook.sh

There are certain electron packages (`siyuan`, `kando`, `rstudio`, `e-search`), which don't use a `resources/app.asar` file; instead they are using a `resources/app` directory.
(they pass asar=false to electron-builder, or they didn't pass asar=true to electron-packager)

---

This logic above assumes `.asar` files, though we could probably just set `electronAppAsar` to the path of the app directory and be fine with it, but then the naming would be confusing.
