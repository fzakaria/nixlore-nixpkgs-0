From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] packages-config.nix: don't index stuff thats not getting evaled
Date: Tue, 26 Aug 2025 12:33:55 +0000
Message-ID: <434501.rc2300850477@nixpkgs.nixlore.dev>
In-Reply-To: <434501.rc2280937949@nixpkgs.nixlore.dev>
References: <434501@nixpkgs.nixlore.dev> <434501.rc2280937949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434501#discussion_r2300850477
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

Let's split the commit that adds all the `recurseIntoAttrs` into separate commits in separate PRs - one for each package set that is touched. This will allow us to see rebuild numbers for each of these changes. Then we can judge these case-by-case.
