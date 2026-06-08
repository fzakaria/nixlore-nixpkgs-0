From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv.mkDerivation: add attributePositionInformation
Date: Mon, 08 Jun 2026 14:24:29 +0000
Message-ID: <522257.rc3373962134@nixpkgs.nixlore.dev>
In-Reply-To: <522257.rc3275212544@nixpkgs.nixlore.dev>
References: <522257@nixpkgs.nixlore.dev> <522257.rc3275212544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522257#discussion_r3373962134
X-GitHub-Login: balsoft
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

> Might be better to call this something like mkDerivationArgumentPositionInformation to make it clear that it's about mkDerivation aguments, in order to not confuse it with e.g mkPythonPackage arguments (which I can see being added later)

I think it would be better to reuse the same attribute for all `mk*` functions, since the purpose is to find where the attributes were set originally.
