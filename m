From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Tue, 19 Aug 2025 17:29:20 +0000
Message-ID: <427944.rc2285894660@nixpkgs.nixlore.dev>
In-Reply-To: <427944.patch.83d1827399cb@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev> <427944.patch.83d1827399cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#discussion_r2285894660
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magma/package.nix b/pkgs/by-name/ma/magma/package.nix
> @@ -176,6 +176,10 @@ stdenv.mkDerivation (finalAttrs: {
>      ]
>    );
>  
> +  env.CFLAGS = "-DADD_" + lib.optionalString rocmSupport " -fopenmp";

Moved these from cmake flags to env vars because the current implementation of cmakeFlags doesn't support spaces in the flag value.
