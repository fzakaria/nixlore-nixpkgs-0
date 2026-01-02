From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroc-ice: fix build failure of forked mcpp
Date: Fri, 02 Jan 2026 07:48:14 +0000
Message-ID: <475929.rc2657014609@nixpkgs.nixlore.dev>
In-Reply-To: <475929.patch.72b516c21688@nixpkgs.nixlore.dev>
References: <475929@nixpkgs.nixlore.dev> <475929.patch.72b516c21688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475929#discussion_r2657014609
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zeroc-ice/package.nix b/pkgs/by-name/ze/zeroc-ice/package.nix
> @@ -2,32 +2,48 @@
> [...]
> -    installFlags = [ "PREFIX=$(out)" ];
> -  };
> +    # zeroc-ice's fork diverges quite a bit from upstream mcpp, so prevAttrs.patches is not used here
> +    patches = [
> +      # See https://github.com/zeroc-ice/mcpp/pull/12
> +      (fetchpatch2 {
> +        name = "mcpp-zeroc-ice-mb_init.patch";
> +        url = "https://github.com/zeroc-ice/mcpp/commit/faa694a7171a06f83034fd869adc4cffa2ae0c18.patch?full_index=1";

Please vendor the patches that have not been upstreamed yet.

https://github.com/NixOS/nixpkgs/tree/master/pkgs#patches
