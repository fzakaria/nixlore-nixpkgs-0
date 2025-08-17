From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] packages-config.nix: don't index stuff thats not getting evaled
Date: Sun, 17 Aug 2025 16:53:03 +0000
Message-ID: <434501.rc2280949041@nixpkgs.nixlore.dev>
In-Reply-To: <434501.rc2280937949@nixpkgs.nixlore.dev>
References: <434501@nixpkgs.nixlore.dev> <434501.rc2280937949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434501#discussion_r2280949041
X-GitHub-Login: wolfgangwalther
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

`rPackages` was disabled in ccd1029f58a3bb9eca32d81bf3f33cb4be25cc66, like the others, too. The discussion for this was in #12203. It was also noted:

> I suppose we could disable the builds for R since those packages tend to compile very quickly

So maybe, build-wise, adding R packages wouldn't be that much of a problem. Not sure. Eval times would certainly go up, though. For GHA, this is an increase of 15 seconds, from 2:30 to 2:45 right now. That should work.

I can't estimate what the consequences for Hydra would be, however.

@vcunat you were involved in that issue above back then as well. WDYT? Are we ready to enable `rPackages` again or not?
