From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: fix build for musl
Date: Thu, 31 Jul 2025 11:15:46 +0000
Message-ID: <429585.rc2245091570@nixpkgs.nixlore.dev>
In-Reply-To: <429585.rc2244407997@nixpkgs.nixlore.dev>
References: <429585@nixpkgs.nixlore.dev> <429585.rc2244407997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429585#discussion_r2245091570
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e2/e2fsprogs/package.nix b/pkgs/by-name/e2/e2fsprogs/package.nix
> @@ -24,6 +24,14 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  patches = [
> +    (fetchurl {
> +      name = "musl.patch";
> +      url = "https://lore.kernel.org/linux-ext4/20250722194053.GO2672022@frogsfrogsfrogs/raw";
> +      hash = "sha256-8I5bBZB9VA8wHXYJc8f9xSVBs1cTzj+5+4fVY/Ojvxw=";
> +    })

The patch doesn't fix musl specifically but rather rewrites logging in such a way that fixes different interpretations of stdout in c libraries. That's why I think upstream's naming is more appropriate here. I would be fine with it if the patch was simple musl-related flags, but I think change is substantial enough to warrant a proper name.

I also think it's much easier to note if the patch can be dropped, and if so when, now; then to crawl for it again sometime in the future by someone (maybe even myself) who has no context of the patch. It saves work at no cost.
