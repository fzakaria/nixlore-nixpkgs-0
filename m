From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv.mkDerivation: add attributePositionInformation
Date: Wed, 20 May 2026 15:36:44 +0000
Message-ID: <522257.rc3275212544@nixpkgs.nixlore.dev>
In-Reply-To: <522257.patch.bef416a1b6ae@nixpkgs.nixlore.dev>
References: <522257@nixpkgs.nixlore.dev> <522257.patch.bef416a1b6ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522257#discussion_r3275212544
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -1038,6 +1038,22 @@ let
>  
>          inherit passthru overrideAttrs;
>          inherit meta;
> +
> +        # Pass through attribute position information for our input attrs.
> +        # The reason this is here and not in meta is to avoid polluting `nix-env --meta` even more.
> +        attributePositionInformation =

Might be better to call this something like `mkDerivationArgumentPositionInformation` to make it clear that it's about mkDerivation aguments, in order to not confuse it with e.g mkPythonPackage arguments (which I can see being added later)

Also take a look at `lib.extendMkDerivation`, which nowadays is used for perhaps all such "downstream" mkDerivation builders. Perhaps this functionality is more generic or makes more sense there
