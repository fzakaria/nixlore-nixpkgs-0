From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] packages-config.nix: don't index stuff thats not getting evaled
Date: Sun, 17 Aug 2025 16:14:39 +0000
Message-ID: <434501.rc2280937949@nixpkgs.nixlore.dev>
In-Reply-To: <434501.patch.288d13a9cebc@nixpkgs.nixlore.dev>
References: <434501@nixpkgs.nixlore.dev> <434501.patch.288d13a9cebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434501#discussion_r2280937949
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

Commenting here, but that's for the whole commit: This also causes all these packages to additionally be built by hydra, right? I think that's a *massive* number of packages added.

I don't think we should or even can do this for all of these.

I see that you want to include all of these in Eval, and that makes sense. At the same time, we'd have to ensure that they're not built in Hydra, though.
