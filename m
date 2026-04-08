From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.{compiler,packages}.microhs: init at 0.15.4.0
Date: Wed, 08 Apr 2026 15:38:12 +0000
Message-ID: <460845.rc3052477173@nixpkgs.nixlore.dev>
In-Reply-To: <460845.rc2590596830@nixpkgs.nixlore.dev>
References: <460845@nixpkgs.nixlore.dev> <460845.rc2590596830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460845#discussion_r3052477173
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/microhs/boot.nix b/pkgs/development/compilers/microhs/boot.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "microhs";
> +  version = "${microhs-src.version}-hugs";
> +
> +  inherit (microhs-src) src;
> +
> +  patches = [ patches/hugs.patch ];

Patch looks okay to maintain since it's not that deep. I wouldn't expect the ViewPatterns stuff to be merged because it is ugly code often enough.

We could try to upstream some of this though, e.g. what about adding a `HUGS` cpp definition which handles all the removal e.g. of the NFData stuff, `seq`s and interactive mode?
