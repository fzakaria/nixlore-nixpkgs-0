From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poppler: fix mat2 build on Darwin by backporting upstream bugfix
Date: Wed, 29 Jul 2026 11:14:17 +0000
Message-ID: <546126.rc3673628424@nixpkgs.nixlore.dev>
In-Reply-To: <546126.rc3673396529@nixpkgs.nixlore.dev>
References: <546126@nixpkgs.nixlore.dev> <546126.rc3673396529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546126#discussion_r3673628424
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
> @@ -74,6 +76,16 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-TLTlo9yMte7HUciiPIuhn2H5be3AzQfSruawyOLPa6Q=";
>    };
>  
> +  patches = [
> +    # Backports Darwin crash fix from upstream
> +    # https://gitlab.freedesktop.org/poppler/poppler/-/work_items/1743
> +    (fetchpatch2 {

Do not forget to update the hash, since the output is different: `sha256-+eWqVK/v3Ys9k2+z/dCoS2o82m039UER1StMUW4PIgM=`
