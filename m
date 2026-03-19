From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autotier: fix build with boost 1.89+
Date: Thu, 19 Mar 2026 22:21:17 +0000
Message-ID: <501145.rc2963012845@nixpkgs.nixlore.dev>
In-Reply-To: <501145.rc2959625085@nixpkgs.nixlore.dev>
References: <501145@nixpkgs.nixlore.dev> <501145.rc2959625085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501145#discussion_r2963012845
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autotier/package.nix b/pkgs/by-name/au/autotier/package.nix
> @@ -41,6 +41,11 @@ stdenv.mkDerivation (finalAttrs: {
>      })
>    ];
>  
> +  postPatch = ''
> +    # Fix build with boost 1.89+ where boost_system became header-only
> +    substituteInPlace makefile --replace-fail "-lboost_system" ""

Comment updated
