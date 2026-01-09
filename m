From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartmontools: update drivedb; move to github; support auto updates
Date: Fri, 09 Jan 2026 19:31:53 +0000
Message-ID: <478194.rc2677387198@nixpkgs.nixlore.dev>
In-Reply-To: <478194.patch.c85a3f220582@nixpkgs.nixlore.dev>
References: <478194@nixpkgs.nixlore.dev> <478194.patch.c85a3f220582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478194#discussion_r2677387198
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smartmontools/package.nix b/pkgs/by-name/sm/smartmontools/package.nix
> @@ -27,21 +22,26 @@ let
> [...]
> +    owner = "smartmontools";
> +    repo = "smartmontools";
> +    tag = "RELEASE_${lib.replaceString "." "_" finalAttrs.version}";
> +    hash = "sha256-/2J73F97yiPlUnGkzewWzU+sARaeqgVc/3ScjVlHhQE=";
>    };
>  
> +  prePatch = ''
> +    cd smartmontools

Is this needed for the build too, or just the patch? It feels a bit ugly.

If it's only needed for the patch, we could instead add `smartmontools/` to the filepaths in the patch. Even if cd-ing is needed elsewhere, I wonder if it's more explicit to a) fix the patch and b) do the `cd` in the relevant phase?
