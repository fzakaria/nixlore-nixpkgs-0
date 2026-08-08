From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauon: use libayatana-appindicator and expose it at runtime
Date: Sat, 08 Aug 2026 15:30:41 +0000
Message-ID: <549863.rc3740966016@nixpkgs.nixlore.dev>
In-Reply-To: <549863.patch.cc54817d0468@nixpkgs.nixlore.dev>
References: <549863@nixpkgs.nixlore.dev> <549863.patch.cc54817d0468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549863#discussion_r3740966016
X-GitHub-Login: alfarelcynthesis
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

The issue seems to imply that this is unnecessary, and that the appindicator dependency is only important at runtime (from the `makeLibraryPath`). Given the package already builds fine without adding this, I'm inclined to believe that.

Unless there's some other reason to add `libayatana-appindictor` to the `buildInputs`, please remove it.
