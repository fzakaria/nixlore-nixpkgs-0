From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Sat, 16 Aug 2025 11:43:41 +0000
Message-ID: <432957.rc2280390884@nixpkgs.nixlore.dev>
In-Reply-To: <432957.rc2279741662@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.rc2279741662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2280390884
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

As for the setup hooks that still fail to support structual attrs, let's consider such failure their bugs.
