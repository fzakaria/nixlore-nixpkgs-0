From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: migrate to by-name
Date: Sat, 13 Jun 2026 12:09:45 +0000
Message-ID: <529333.rc3407933301@nixpkgs.nixlore.dev>
In-Reply-To: <529333.patch.dae9680cc0f3@nixpkgs.nixlore.dev>
References: <529333@nixpkgs.nixlore.dev> <529333.patch.dae9680cc0f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529333#discussion_r3407933301
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satallax/package.nix b/pkgs/by-name/sa/satallax/package.nix
> @@ -25,7 +29,7 @@ stdenv.mkDerivation rec {
>    buildInputs = [ zlib ];
>  
>    src = fetchurl {
> -    url = "https://www.ps.uni-saarland.de/~cebrown/satallax/downloads/${pname}-${version}.tar.gz";
> +    url = "https://www.ps.uni-saarland.de/~cebrown/satallax/downloads/satallax-${finalAttrs.version}.tar.gz";
>      sha256 = "1kvxn8mc35igk4vigi5cp7w3wpxk2z3bgwllfm4n3h2jfs0vkpib";

Could be `hash` as you done in other commits (also SRI, but maybe that *does* trigger a rebuild)
