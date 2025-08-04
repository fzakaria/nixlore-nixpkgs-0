From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests: run more of them in ci and hydra
Date: Mon, 04 Aug 2025 20:18:58 +0000
Message-ID: <428706.rc2252503157@nixpkgs.nixlore.dev>
In-Reply-To: <428706.rc2251947935@nixpkgs.nixlore.dev>
References: <428706@nixpkgs.nixlore.dev> <428706.rc2251947935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428706#discussion_r2252503157
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cross/default.nix b/pkgs/test/cross/default.nix
> @@ -222,5 +222,10 @@ in
> [...]
>    );
>  
> -  inherit mbuffer sanity;
> +  sanity = pkgs.buildEnv {
> +    name = "sanity";
> +    paths = sanity;
> +    ignoreCollisions = true;
> +  };

Hydra does not build drv in lists, so the intention was to create an env with all the packages in the list so that Hydra builds all of them for testing.
