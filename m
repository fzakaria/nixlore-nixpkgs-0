From: "eetwas" <eetwas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencollada: homogenize and patch for cmake4
Date: Tue, 23 Sep 2025 06:25:11 +0000
Message-ID: <445329.rc2371284414@nixpkgs.nixlore.dev>
In-Reply-To: <445329.rc2370841655@nixpkgs.nixlore.dev>
References: <445329@nixpkgs.nixlore.dev> <445329.rc2370841655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445329#discussion_r2371284414
X-GitHub-Login: eetwas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencollada/package.nix b/pkgs/by-name/op/opencollada/package.nix
> @@ -20,13 +21,28 @@ stdenv.mkDerivation rec {
>      sha256 = "1ym16fxx9qhf952vva71sdzgbm7ifis0h1n5fj1bfdj8zvvkbw5w";
>    };
>  
> -  patches = [
> -    ./pcre.patch
> +  # Fix freaky dos-style CLRF things
> +  prePatch = ''

In my opinion this fits better into `prePatch`.

The reason this needs to be applied is one of the patches and not for some general reason that affects the source itself in any meaningful way.
So for me, logically, it should be grouped with the patch phase. But I'm open to different opinions.
