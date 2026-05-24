From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnat16Packages.{gprbuild{,-boot},gnatcoll-core}: fix build
Date: Sun, 24 May 2026 07:47:45 +0000
Message-ID: <523094.rc3294081519@nixpkgs.nixlore.dev>
In-Reply-To: <523094.rc3293874433@nixpkgs.nixlore.dev>
References: <523094@nixpkgs.nixlore.dev> <523094.rc3293874433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523094#discussion_r3294081519
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gprbuild/boot.nix b/pkgs/development/ada-modules/gprbuild/boot.nix
> @@ -36,6 +37,20 @@ stdenv.mkDerivation {
>      which
>    ];
>  
> +  # Fix compilation with GNAT 16
> +  patches = lib.optionals (lib.versionAtLeast gnat.version "16") [

Yes, the package doesn't build with some of the older gnat versions with this patch applied, so I thought it would be safest to only include it for gnat16. Saving rebuilds is a nice side effect.
