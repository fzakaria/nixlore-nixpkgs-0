From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] packages-config.nix: don't index stuff thats not getting evaled
Date: Sun, 17 Aug 2025 22:31:24 +0000
Message-ID: <434501.rc2281043955@nixpkgs.nixlore.dev>
In-Reply-To: <434501.rc2280937949@nixpkgs.nixlore.dev>
References: <434501@nixpkgs.nixlore.dev> <434501.rc2280937949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434501#discussion_r2281043955
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3514,9 +3514,9 @@ with pkgs;
>  
>    importNpmLock = callPackages ../build-support/node/import-npm-lock { };
>  
> -  nodePackages_latest = dontRecurseIntoAttrs nodejs_latest.pkgs;
> +  nodePackages_latest = recurseIntoAttrs nodejs_latest.pkgs;
>  
> -  nodePackages = dontRecurseIntoAttrs nodejs.pkgs;

> `rPackages` was disabled in [ccd1029](https://github.com/NixOS/nixpkgs/commit/ccd1029f58a3bb9eca32d81bf3f33cb4be25cc66), like the others, too. The discussion for this was in #12203. It was also noted:
>
> > I suppose we could disable the builds for R since those packages tend to compile very quickly
>
> So maybe, build-wise, adding R packages wouldn't be that much of a problem. Not sure. Eval times would certainly go up, though. For GHA, this is an increase of 15 seconds, from 2:30 to 2:45 right now. That should work.
>
> I can't estimate what the consequences for Hydra would be, however.
>
> @vcunat you were involved in that issue above back then as well. WDYT? Are we ready to enable `rPackages` again or not?

I would very much like to see rPackages re-enabled if there's sufficient capacity. With it disabled, we have very little visibility of the state of the tree as the r-updates jobset has also been disabled in hydra since last year. Currently I'm running a hydra instance on my desktop to help with bumping rPackges while maintining a good overall state.

I've attached a plot using data I took from my hydra instance (buildoutputs table in postgres) showing the build times for packages. It shows that the vast majority of builds in the tree are quite small, with 99% of jobs finishing in under 60s. Evaluation seems to take ~ 108s.

https://github.com/user-attachments/assets/f6f1116e-9a71-4041-897e-b534f7370237
