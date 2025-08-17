From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] packages-config.nix: don't index stuff thats not getting evaled
Date: Sun, 17 Aug 2025 16:37:30 +0000
Message-ID: <434501.rc2280944724@nixpkgs.nixlore.dev>
In-Reply-To: <434501.rc2280937949@nixpkgs.nixlore.dev>
References: <434501@nixpkgs.nixlore.dev> <434501.rc2280937949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434501#discussion_r2280944724
X-GitHub-Login: jopejoe1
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

It seems like most of these come from `rPackages` so it's probably fine to just leave that one out for now and see what can be done about that.
