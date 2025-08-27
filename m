From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fusePackages: eval and build
Date: Wed, 27 Aug 2025 13:35:22 +0000
Message-ID: <437198.rc2303956810@nixpkgs.nixlore.dev>
In-Reply-To: <437198@nixpkgs.nixlore.dev>
References: <437198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437198#discussion_r2303956810
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10486,7 +10486,7 @@ with pkgs;
>      inherit (linuxPackages) kernel;
>    };
>  
> -  fusePackages = dontRecurseIntoAttrs (
> +  fusePackages = recurseIntoAttrs (

Let's revert this part - it doesn't help at all. These packges are already built anyway.
