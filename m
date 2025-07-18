From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnemosyne: use pyproject = true, clean up, fix locales
Date: Fri, 18 Jul 2025 16:56:37 +0000
Message-ID: <426440.rc2216494935@nixpkgs.nixlore.dev>
In-Reply-To: <426440.patch.f2c2c77abf8e@nixpkgs.nixlore.dev>
References: <426440@nixpkgs.nixlore.dev> <426440.patch.f2c2c77abf8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426440#discussion_r2216494935
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mn/mnemosyne/package.nix b/pkgs/by-name/mn/mnemosyne/package.nix
> @@ -1,49 +1,48 @@
> [...]
> +  pyproject = true;
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/project/mnemosyne-proj/mnemosyne/mnemosyne-${version}/Mnemosyne-${version}.tar.gz";
>      sha256 = "sha256-zI79iuRXb5S0Y87KfdG+HKc0XVNQOAcBR7Zt/OdaBP4=";
>    };
>  
> -  nativeBuildInputs = with python3Packages; [ pyqtwebengine.wrapQtAppsHook ];

This was just an alias for `libsForQt5.wrapQtAppsHook` which is incorrect, since this package uses qt6.
