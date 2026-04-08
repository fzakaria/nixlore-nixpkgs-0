From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.{compiler,packages}.microhs: init at 0.15.4.0
Date: Wed, 08 Apr 2026 17:31:03 +0000
Message-ID: <460845.rc3053081752@nixpkgs.nixlore.dev>
In-Reply-To: <460845.rc2590596830@nixpkgs.nixlore.dev>
References: <460845@nixpkgs.nixlore.dev> <460845.rc2590596830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460845#discussion_r3053081752
X-GitHub-Login: AlexandreTunstall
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

> e.g. what about adding a HUGS cpp definition which handles all the removal

I'd prefer to avoid CPP because it would complicate the bootstrap (mhs doesn't require CPP).
That said, I will see what I can do.
