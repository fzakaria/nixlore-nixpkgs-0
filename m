From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crow-translate: 3.1.0 -> 4.0.2
Date: Fri, 12 Sep 2025 13:35:55 +0000
Message-ID: <441512.rc2344287228@nixpkgs.nixlore.dev>
In-Reply-To: <441512.patch.c158b6865ff5@nixpkgs.nixlore.dev>
References: <441512@nixpkgs.nixlore.dev> <441512.patch.c158b6865ff5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441512#discussion_r2344287228
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crow-translate/package.nix b/pkgs/by-name/cr/crow-translate/package.nix
> @@ -5,65 +5,86 @@
> [...]
>      extra-cmake-modules
> -    qt5.qttools
> -    qt5.wrapQtAppsHook
> +    qt6.qttools
> +    qt6.wrapQtAppsHook
>    ];
> -
> +  cmakeFlags = [ "-DWITH_PIPER_TTS=ON" ];

A bit of a nit, but moving `cmakeFlags` under the build deps would be more readable, especially considering we might need to add more in the future.
