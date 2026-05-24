From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnat16Packages.{gprbuild{,-boot},gnatcoll-core}: fix build
Date: Sun, 24 May 2026 04:10:09 +0000
Message-ID: <523094.rc3293879798@nixpkgs.nixlore.dev>
In-Reply-To: <523094.rc3293874433@nixpkgs.nixlore.dev>
References: <523094@nixpkgs.nixlore.dev> <523094.rc3293874433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523094#discussion_r3293879798
X-GitHub-Login: sempiternal-aurora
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

I just realised, this will likely cause many more rebuilds as it would rebuild all of gnat13, and thus everything that depends on gnat, which I think is only another 60 packages, but something to keep in mind. Shouldn't put it over the 500 rebuild staging threshold though.
