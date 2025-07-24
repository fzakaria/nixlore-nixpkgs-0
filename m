From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] top-level/release-attrpaths-superset: remove __attrsFailEvaluation
Date: Thu, 24 Jul 2025 15:09:42 +0000
Message-ID: <428015.rc2228808707@nixpkgs.nixlore.dev>
In-Reply-To: <428015.patch.59233ecd0d0d@nixpkgs.nixlore.dev>
References: <428015@nixpkgs.nixlore.dev> <428015.patch.59233ecd0d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428015#discussion_r2228808707
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10099,15 +10098,11 @@ with pkgs;
> [...]
> -      callPackage ../development/r-modules {
> -        overrides = (config.rPackageOverrides or (_: { })) pkgs;
> -      }
> -    ))
> -    // {
> -      __attrsFailEvaluation = true;
> -    };
> +  rPackages = dontRecurseIntoAttrs (

I'm a little suspicious of this. Adding it to the notebook of "maybe this is a bug".
