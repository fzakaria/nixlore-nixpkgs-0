From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autotier: fix build with boost 1.89+
Date: Thu, 19 Mar 2026 19:37:10 +0000
Message-ID: <501145.rc2962290917@nixpkgs.nixlore.dev>
In-Reply-To: <501145.rc2959625085@nixpkgs.nixlore.dev>
References: <501145@nixpkgs.nixlore.dev> <501145.rc2959625085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501145#discussion_r2962290917
X-GitHub-Login: jadewilk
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

@wineee upstream looks abandoned, or forked off and continued in private; it hasnt been touched in about 5 years - so doubt prs will go far.

I dont personally have any interest in learning more cpp to poke around in it, but if someone has the energy to hard fork and keep a maintained branch around, they're more than welcome to, and we could switch the nix package to use that instead.
