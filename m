From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gmsh: 3.13.1 -> 3.14.0
Date: Wed, 23 Jul 2025 23:34:23 +0000
Message-ID: <426043.rc2226952376@nixpkgs.nixlore.dev>
In-Reply-To: <426043.patch.2de67f8be5de@nixpkgs.nixlore.dev>
References: <426043@nixpkgs.nixlore.dev> <426043.patch.2de67f8be5de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426043#discussion_r2226952376
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gm/gmsh/package.nix b/pkgs/by-name/gm/gmsh/package.nix
> @@ -82,11 +87,30 @@ stdenv.mkDerivation rec {
> [...]
> +      ];
> +      icon = "gmsh";
> +    })
> +  ];
> +
> +  postInstall =
> +    lib.optionalString stdenv.hostPlatform.isLinux ''
> +      install -Dm644 ${./gmsh.svg} $out/share/icons/hicolor/scalable/apps/gmsh.svg

Can we fetchurl instead?
