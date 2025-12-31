From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: fix regression in `buildComposerProject2`
Date: Wed, 31 Dec 2025 02:34:49 +0000
Message-ID: <475201.rc2654668296@nixpkgs.nixlore.dev>
In-Reply-To: <475201.rc2652336085@nixpkgs.nixlore.dev>
References: <475201@nixpkgs.nixlore.dev> <475201.rc2652336085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475201#discussion_r2654668296
X-GitHub-Login: ShamrockLee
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

It just came to me that the intention of the original author (of all those `{ x ? finalAttrs.x or default }`) is to effectively construct a let-in block with `x = finalAttrs.x`. I was persuaded into thinking that it would work when reviewing the change.

We need to get it fixed before it is forgotten, but the diff size and complexity would be greater than what we are changing now. We should place the `finalAttrs` fix in a subsequent PR.
