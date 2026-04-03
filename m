From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {wolfssl,vde2}: correct `meta.license`; vde2: switch to Mbed TLS
Date: Fri, 03 Apr 2026 06:42:54 +0000
Message-ID: <504446.rc3031679899@nixpkgs.nixlore.dev>
In-Reply-To: <504446.patch.3d669a98fb8b@nixpkgs.nixlore.dev>
References: <504446@nixpkgs.nixlore.dev> <504446.patch.3d669a98fb8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504446#discussion_r3031679899
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vd/vde2/package.nix b/pkgs/by-name/vd/vde2/package.nix
> @@ -20,6 +20,14 @@ stdenv.mkDerivation (finalAttrs: {
>    };
> 
>    patches = [
> +    # Backport support for Mbed TLS.
> +    #
> +    # See: <https://github.com/virtualsquare/vde-2/issues/69>
> +    (fetchpatch {
> +      url = "https://github.com/virtualsquare/vde-2/commit/e3f701978a0a20e56cd9829353d110d4ddcedd90.patch";

Might be nice to have a name for the patch?
