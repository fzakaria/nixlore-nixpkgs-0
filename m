From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Thu, 23 Oct 2025 22:15:02 +0000
Message-ID: <432957.rc2457597814@nixpkgs.nixlore.dev>
In-Reply-To: <432957.rc2410602997@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.rc2410602997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2457597814
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
> @@ -13,114 +13,157 @@ let
> [...]
> +        # Additional stdenv.mkDerivation arguments
> +        # such as nativeBuildInputs/buildInputs for postBuild dependencies.
> +        derivationArgs ? { },
> +
> +        # Placeholder name arguments.
> +        name ? null,
> +        pname ? null,
> +        version ? null,

It is handled here:
https://github.com/NixOS/nixpkgs/blob/5cd4b4a6852d196cb2aff28945942d05d6fba697/lib/customisation.nix#L847-L850

With `extendsWithExclusion` defined as:
https://github.com/NixOS/nixpkgs/blob/5cd4b4a6852d196cb2aff28945942d05d6fba697/lib/customisation.nix#L830-L835

Essentially `fpargs` (the original args passed to the build helper) is extended by this `extendDrvArgs` overlay, so it doesn't need to explicitly handle anything that doesn't need modifying, defaults, etc.

Here the `?null` default is nominal  - just so that the arg appears in `functionArgs` - but the _actual_ default behaviour is that the attr is missing when not supplied.
