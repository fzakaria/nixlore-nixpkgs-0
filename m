From: "somasis" <somasis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tageditor: switch to using Qt6
Date: Sat, 30 Aug 2025 07:18:28 +0000
Message-ID: <438456.rc2311827945@nixpkgs.nixlore.dev>
In-Reply-To: <438456.rc2311733459@nixpkgs.nixlore.dev>
References: <438456@nixpkgs.nixlore.dev> <438456.rc2311733459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438456#discussion_r2311827945
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tageditor/package.nix b/pkgs/by-name/ta/tageditor/package.nix
> @@ -26,21 +26,27 @@ stdenv.mkDerivation rec {
> [...]
>      tagparser
>    ];
>  
> +  cmakeFlags = [
> +    "-DQT_PACKAGE_PREFIX=Qt6"
> +    "-DQt6_DIR=${qt6.qtbase}/lib/cmake/Qt6"
> +    "-DQt6WebEngineWidgets_DIR=${qt6.qtwebengine}/lib/cmake/Qt6WebEngineWidgets"
> +    # "-DQUICK_GUI=ON" # Use the QML-based GUI.

Actually, I think the `-DQUICK_GUI=ON` is unnecessary, I meant to remove it before committing. It was from before I had gotten a successful build and I think it defaults to on when Qt6 is detected anyway...
