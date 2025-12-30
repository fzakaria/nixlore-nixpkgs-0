From: "liammcdermott" <liammcdermott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: fix regression in `buildComposerProject2`
Date: Tue, 30 Dec 2025 21:36:09 +0000
Message-ID: <475201.rc2653938047@nixpkgs.nixlore.dev>
In-Reply-To: <475201.rc2652336085@nixpkgs.nixlore.dev>
References: <475201@nixpkgs.nixlore.dev> <475201.rc2652336085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475201#discussion_r2653938047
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

Thank you for the review and guidance @drupol and @ShamrockLee ! I have pushed the change you requested.

There's a very similar function in `pkgs/build-support/php/builders/v2/build-composer-vendor.nix`. Let me know if I should push another commit to update the default parameters there too.
