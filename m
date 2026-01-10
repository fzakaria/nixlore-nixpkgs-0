From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartmontools: update drivedb; move to github; support auto updates
Date: Sat, 10 Jan 2026 01:31:02 +0000
Message-ID: <478194.rc2678116172@nixpkgs.nixlore.dev>
In-Reply-To: <478194.rc2677387198@nixpkgs.nixlore.dev>
References: <478194@nixpkgs.nixlore.dev> <478194.rc2677387198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478194#discussion_r2678116172
X-GitHub-Login: Samasaur1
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

I don't love it, yeah, but it is needed for the build as well. We could fix the patch (and the symlinking of the new drivedb) and cd before the build, but essentially the entire build process is meant to run from within the source directory.
