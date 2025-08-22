From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSavannah: deprecate
Date: Fri, 22 Aug 2025 22:21:16 +0000
Message-ID: <435964.rc2294856796@nixpkgs.nixlore.dev>
In-Reply-To: <435964.rc2294816439@nixpkgs.nixlore.dev>
References: <435964@nixpkgs.nixlore.dev> <435964.rc2294816439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435964#discussion_r2294856796
X-GitHub-Login: ghost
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

To clarify, do you mean use `lib.warnOnInstantiate` in `pkgs/build-support/fetchsavannah/default.nix` instead of here?
