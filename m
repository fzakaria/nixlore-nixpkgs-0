From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Sat, 16 Aug 2025 11:29:22 +0000
Message-ID: <432957.rc2280387807@nixpkgs.nixlore.dev>
In-Reply-To: <432957.rc2279741662@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.rc2279741662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2280387807
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
> @@ -13,114 +13,142 @@ let
> [...]
>    };
> +
> +  getOptionalAttrs =
> +    names: attrs: lib.getAttrs (lib.intersectLists names (lib.attrNames attrs)) attrs;
>  in
> 
> +# We currently still rely on this custom overrider `<env-pkg>.override`,
> +# as fixing the structured attribute support would change the `<pkg>.overrideAttrs` interface.

> Since we set `buildCommand`, the phases will not be run. I think this means that setup hooks won't be run at all.
> 
> So we just need to deal with `postBuild`, which is manually ran in the buildCommand.
> 
> > So the breaking change would be, because the structured attrs file is not additionally loaded as bash variables?
> 
> I think this would actually already happen through `stdenv/setup.sh`.
> 
> So I don't see the breaking part, yet.

Ah, i see.

I thought that a user might pass some random attributes and expects them to be passed to `buildCommand` as environment variables, but that is not possible without the `derivationArgs` argument introduced in this PR or `overrideAttrs`. Since both are not currently supported, there shouldn't be backward incompatibility issues.
