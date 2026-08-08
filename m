From: "rokokol" <rokokol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauon: use libayatana-appindicator and expose it at runtime
Date: Sat, 08 Aug 2026 20:28:04 +0000
Message-ID: <549863.rc3741558698@nixpkgs.nixlore.dev>
In-Reply-To: <549863.rc3740966016@nixpkgs.nixlore.dev>
References: <549863@nixpkgs.nixlore.dev> <549863.rc3740966016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549863#discussion_r3741558698
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
> @@ -93,7 +93,7 @@ python3Packages.buildPythonApplication {
>      flac
>      game-music-emu
>      gtk3
> -    libappindicator
> +    libayatana-appindicator

Agreed, removing it. Noting what `buildInputs` actually did there, though: `gobject-introspection`'s setup hook collects typelibs from `buildInputs` into `GI_TYPELIB_PATH`, and the wrapper bakes that in (`--set GI_TYPELIB_PATH $GI_TYPELIB_PATH`), so the entry wasn't inert — it's what put `AppIndicator3-0.1.typelib` on the runtime path

It doesn't matter here: Tauon 11.1.1 never loads it. There's no `gi.require_version("AppIndicator3", …)` anywhere in the tree, the only mention is a commented-out signature at `t_modules/t_main.py:6896`. And `libayatana-appindicator` ships the typelib under a different namespace (`AyatanaAppIndicator3-0.1`), so keeping it in `buildInputs` wouldn't have preserved the old entry either
