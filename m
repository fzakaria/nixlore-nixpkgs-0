From: "Bekreth" <Bekreth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Replaced boost::asio::io_service with boost::asio::io_context
Date: Tue, 30 Sep 2025 22:03:28 +0000
Message-ID: <447592.rc2392928989@nixpkgs.nixlore.dev>
In-Reply-To: <447592.patch.b79efdffe228@nixpkgs.nixlore.dev>
References: <447592@nixpkgs.nixlore.dev> <447592.patch.b79efdffe228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447592#discussion_r2392928989
X-GitHub-Login: Bekreth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/msp430/mspds/default.nix b/pkgs/development/misc/msp430/mspds/default.nix
> @@ -37,7 +37,10 @@ stdenv.mkDerivation {
>    ];
>    env.NIX_CFLAGS_COMPILE = toString [ "-I${hidapi}/include/hidapi" ];
>  
> -  patches = [ ./bsl430.patch ];
> +  patches = [ 
> +    ./bsl430.patch
> +    ./boost.patch

Verified that this works by doing an `overrideAttrs` and appending this file to a local build.
