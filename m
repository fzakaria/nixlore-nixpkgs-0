From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] basedmypy: drop
Date: Tue, 03 Feb 2026 14:25:50 +0000
Message-ID: <477537.rc2759360359@nixpkgs.nixlore.dev>
In-Reply-To: <477537.rc2666148239@nixpkgs.nixlore.dev>
References: <477537@nixpkgs.nixlore.dev> <477537.rc2666148239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477537#discussion_r2759360359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1788,7 +1788,10 @@ self: super: with self; {
>  
>    base64io = callPackage ../development/python-modules/base64io { };
>  
> -  basedmypy = callPackage ../development/python-modules/basedmypy { };
> +  basedmypy =
> +    lib.warnOnInstantiate
> +      "basedmypy has been deprecated by upstream. Instead, use 'basedpyright' or 'ty'" # added 2026-01-06
> +      (callPackage ../development/python-modules/basedmypy { });

Any usage of it would also fail eval in the CI.

Maybe we can alias it to basedpyright or we just remove it entirely.
