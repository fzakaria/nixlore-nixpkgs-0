From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixVersions: drop nix_2_28 and nix_2_30
Date: Sat, 25 Apr 2026 13:05:01 +0000
Message-ID: <513339.rc3141970310@nixpkgs.nixlore.dev>
In-Reply-To: <513339.patch.e61fd8421e70@nixpkgs.nixlore.dev>
References: <513339@nixpkgs.nixlore.dev> <513339.patch.e61fd8421e70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513339#discussion_r3141970310
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
> @@ -109,6 +109,12 @@ in
>          "dev"
>        ];
>  
> +      patches = [
> +        # Nix 2.31 stopped including globals.hh from store-api.hh, hiding
> +        # the nix::initLibStore declaration.
> +        ./nixt-nix-2.31-globals.patch
> +      ];

I think we can pretty easily support 2.34 upstream - I already bumped the version upstream to 2.33. I will poke there too
