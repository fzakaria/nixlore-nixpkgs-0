From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix build of different packages with gcc-15
Date: Sat, 30 Aug 2025 12:41:06 +0000
Message-ID: <434728.rc2311927491@nixpkgs.nixlore.dev>
In-Reply-To: <434728.patch.f96dd2fe5249@nixpkgs.nixlore.dev>
References: <434728@nixpkgs.nixlore.dev> <434728.patch.f96dd2fe5249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434728#discussion_r2311927491
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/woff2/package.nix b/pkgs/by-name/wo/woff2/package.nix
> @@ -26,7 +27,16 @@ stdenv.mkDerivation rec {
> [...]
> -  patches = lib.optional static ./brotli-static.patch;
> +  patches =
> +    lib.optional static ./brotli-static.patch
> +    # gcc=15 reshuffled c++ headers, and the code that assumed that some
> +    # headers include some others broke.
> +    ++ [
> +      (fetchpatch {
> +        url = "https://patch-diff.githubusercontent.com/raw/google/woff2/pull/176.patch";

yeah OK we cannot submit it like this: the contents of this URL would change if the branch gets changed causinga  hash-mismatch.
Maybe just vendor the patch?
