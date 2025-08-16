From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Sat, 16 Aug 2025 11:24:57 +0000
Message-ID: <432957.rc2280386412@nixpkgs.nixlore.dev>
In-Reply-To: <432957.rc2279741662@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.rc2279741662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2280386412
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

It just came to me that we usually don't provide bavkward compatibility for `pre`- or `post`- stuff. Maybe we could try it on the `master` branch, whose users are expected to tolerate breakage, and fix things that break.
