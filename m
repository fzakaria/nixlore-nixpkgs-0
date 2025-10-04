From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mesa: drop; various: use correct 'mesa'
Date: Sat, 04 Oct 2025 10:12:55 +0000
Message-ID: <448408.rc2403892748@nixpkgs.nixlore.dev>
In-Reply-To: <448408.patch.15f8dd456a6d@nixpkgs.nixlore.dev>
References: <448408@nixpkgs.nixlore.dev> <448408.patch.15f8dd456a6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448408#discussion_r2403892748
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13112,7 +13112,9 @@ self: super: with self; {
>  
>    pygithub = callPackage ../development/python-modules/pygithub { };
>  
> -  pyglet = callPackage ../development/python-modules/pyglet { };
> +  pyglet = callPackage ../development/python-modules/pyglet {
> +    inherit (pkgs) mesa;
> +  };

Mesa is an unused argument in this case and should be removed.
