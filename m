From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] all-packages: do not export lib functions from pkgs
Date: Wed, 29 Oct 2025 08:10:46 +0000
Message-ID: <455775.rc2472074961@nixpkgs.nixlore.dev>
In-Reply-To: <455775.patch.03bb7d81954d@nixpkgs.nixlore.dev>
References: <455775@nixpkgs.nixlore.dev> <455775.patch.03bb7d81954d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455775#discussion_r2472074961
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -111,8 +111,6 @@ with pkgs;
>    # marked with this.
>    inherit (lib) dontRecurseIntoAttrs;
>  
> -  stringsWithDeps = lib.stringsWithDeps;
> -

You'll likely need to move this to become an alias with a warning first. Or at least a throw. But just removing it is a breaking change, because this was previously exposed on the package set.
