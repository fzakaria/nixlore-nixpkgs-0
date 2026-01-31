From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: use stdenv.mkDerivation instead of qt5.mkDerivation
Date: Sat, 31 Jan 2026 03:18:57 +0000
Message-ID: <483875.rc2748784505@nixpkgs.nixlore.dev>
In-Reply-To: <483875.rc2745983696@nixpkgs.nixlore.dev>
References: <483875@nixpkgs.nixlore.dev> <483875.rc2745983696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483875#discussion_r2748784505
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
> @@ -66,7 +67,8 @@ mkDerivation rec {
>    ]
>    ++ lib.optionals enablePsiMedia [
>      pkg-config
> -  ];
> +  ]
> +  ++ [ wrapQtAppsHook ];

this creates another rebuild, but fine
