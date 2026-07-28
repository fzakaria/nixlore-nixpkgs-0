From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poppler: fix mat2 build on Darwin by backporting upstream bugfix
Date: Tue, 28 Jul 2026 23:00:05 +0000
Message-ID: <546126.rc3669757840@nixpkgs.nixlore.dev>
In-Reply-To: <546126.patch.0d6d1e535f58@nixpkgs.nixlore.dev>
References: <546126@nixpkgs.nixlore.dev> <546126.patch.0d6d1e535f58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546126#discussion_r3669757840
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
> @@ -74,6 +79,19 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-TLTlo9yMte7HUciiPIuhn2H5be3AzQfSruawyOLPa6Q=";
>    };
>  
> +  patches = [
> +    # This shouldn't be needed once we bump the version properly, so we drop it, but we're

nit: this comment is a bit too verbose, consider:

```
# fix crashes on darwin (affects mat2)
```
