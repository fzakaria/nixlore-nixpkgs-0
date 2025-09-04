From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python-qt: disable vulnerable Qt5 webengine by default, add Qt6 support, clean, adopt
Date: Thu, 04 Sep 2025 11:58:38 +0000
Message-ID: <437521.rc2321828327@nixpkgs.nixlore.dev>
In-Reply-To: <437521.patch.fb015a02d6ca@nixpkgs.nixlore.dev>
References: <437521@nixpkgs.nixlore.dev> <437521.patch.fb015a02d6ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437521#discussion_r2321828327
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/python-qt/default.nix b/pkgs/development/libraries/python-qt/default.nix
> @@ -22,16 +36,50 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ++ lib.optionals qt6Support [
> +    qt5compat
> +    qtwebengine # optional and vulnerable in Qt5
> +  ]
> +  ++ lib.optionals (!qt6Support) [
>      qtxmlpatterns
> -    qtwebengine
>    ];

This doesn't look proper cross compileable to me 😅
