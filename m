From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSavannah: deprecate
Date: Fri, 22 Aug 2025 21:52:17 +0000
Message-ID: <435964.rc2294816439@nixpkgs.nixlore.dev>
In-Reply-To: <435964.r3146198709@nixpkgs.nixlore.dev>
References: <435964@nixpkgs.nixlore.dev> <435964.r3146198709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435964#discussion_r2294816439
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -687,7 +687,10 @@ with pkgs;
>  
>    fetchFromBitbucket = callPackage ../build-support/fetchbitbucket { };
>  
> -  fetchFromSavannah = callPackage ../build-support/fetchsavannah { };
> +  fetchFromSavannah =
> +    lib.warn "`fetchFromSavannah` is deprecated and will be removed in a future release." callPackage
> +      ../build-support/fetchsavannah
> +      { };

We shouldn't do it this way; instead, use `lib.warnOnInstantiate` on the derivation that `fetchFromSavannah` produces.
