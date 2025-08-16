From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Sat, 16 Aug 2025 11:04:31 +0000
Message-ID: <432957.rc2280378157@nixpkgs.nixlore.dev>
In-Reply-To: <432957.rc2279741662@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.rc2279741662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2280378157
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

> This would not change the overrideAttrs interface either, right?

Yes, it won't change the overriding interface. (I personally feel like replacing `env.pkgs` with a structual `env.pathSpecs` and make it part of the public interface, so that people could add paths with custom priority.)

Nevertheless, it's a tree-wide backward-incompatible change whose impact spreads across several language- and framework-specific toolchain. Python's `python3Packagrs.buildEnv` is currently a `pkgs.buildEnv`-constructed package, and `python3.withPackabes` is implemented by overriding `python3Packages.buildEnv`. In addition, it provides `postBuild` to allow appending custom commands. In the worst case scenario, we'll have to test dependent packages and frameworks one by one and do our best to inform users about the breakage.
