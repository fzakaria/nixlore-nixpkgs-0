From: "liammcdermott" <liammcdermott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: fix regression in `buildComposerProject2`
Date: Tue, 30 Dec 2025 18:09:37 +0000
Message-ID: <475201.rc2653568636@nixpkgs.nixlore.dev>
In-Reply-To: <475201.rc2652336085@nixpkgs.nixlore.dev>
References: <475201@nixpkgs.nixlore.dev> <475201.rc2652336085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475201#discussion_r2653568636
X-GitHub-Login: liammcdermott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/builders/v2/build-composer-project.nix b/pkgs/build-support/php/builders/v2/build-composer-project.nix
> @@ -13,9 +13,9 @@ let
>        composer ? finalAttrs.php.packages.composer or toplevel.php.packages.composer,
>        composerLock ? finalAttrs.composerLock or null,
>        vendorHash ? finalAttrs.vendorHash or "",
> -      composerNoDev ? finalAttrs.composerNoDev or true,
> -      composerNoPlugins ? finalAttrs.composerNoPlugins or true,
> -      composerNoScripts ? finalAttrs.composerNoScripts or true,
> +      composerNoDev ? true,
> +      composerNoPlugins ? true,

> Why those changes ?

Those parameters need to be added to the top-level attrset, and I got an infinite recursion error without this change.

> And why not doing the same to other parameters ?

The default parameter values were already a mishmash where some provided default values and others referenced `finalAttrs`, so I just made the minimal change necessary to fix the bug.

Moreover, I'm not 100% certain what the practical difference is between the different styles, but I did test that removing references to `finalAttrs` didn't break the functionality of `composerNoDev`, `composerNoPlugins`, and `composerNoScripts`.

Should I make the same change for `composerLock`, `vendorHash`, and `composerStrictValidation`?
