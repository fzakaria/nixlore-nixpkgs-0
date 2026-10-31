From: "Riey" <Riey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] kime: 3.1.1 -> 3.2.0
Date: Sat, 31 Oct 2026 11:06:34 +0000
Message-ID: <577828.rc4431492919@nixpkgs.nixlore.dev>
In-Reply-To: <577828.patch.e4a4f248edaa@nixpkgs.nixlore.dev>
References: <577828@nixpkgs.nixlore.dev> <577828.patch.e4a4f248edaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577828#discussion_r4431492919
X-GitHub-Login: Riey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kime/package.nix b/pkgs/by-name/ki/kime/package.nix
> @@ -104,24 +132,28 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    ++ lib.optionals withGtk3 [ gtk3 ]
> -    ++ lib.optionals withGtk4 [ gtk4 ]
> -    ++ lib.optionals withQt5 [ qt5.qtbase ]
> -    ++ lib.optionals withQt6 [ qt6.qtbase ];
> +  buildInputs = [
> +    libxkbcommon
> +    wayland
> +  ]

Why not use `withWayland` option? Is these dependencies required without wayland option?
