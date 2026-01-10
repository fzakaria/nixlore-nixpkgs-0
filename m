From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sieve-editor-gui: Pin nodejs to nodejs22
Date: Sat, 10 Jan 2026 22:36:20 +0000
Message-ID: <477694.rc2679040070@nixpkgs.nixlore.dev>
In-Reply-To: <477694.rc2677628980@nixpkgs.nixlore.dev>
References: <477694@nixpkgs.nixlore.dev> <477694.rc2677628980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477694#discussion_r2679040070
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sieve-editor-gui/package.nix b/pkgs/by-name/si/sieve-editor-gui/package.nix
> @@ -28,7 +29,7 @@ let
>        '';
>  in
>  
> -buildNpmPackage {
> +buildNpmPackage.override { nodejs = nodejs_22; } {

> @khaneliman the override is absolutely required right now as recently the default node changed from v22 to v24 (https://github.com/NixOS/nixpkgs/pull/462407) 
> 
>This package is failing because it is not playing nicely with node v24.  
There is a patch for upstream in progress as mentioned earlier (https://github.com/NixOS/nixpkgs/pull/477694#pullrequestreview-3639518149)  
This patch by ``lzszt`` is intended to mitigate the impact here in nixpkgs while we wait for it to get fixed upstream.

You completely misunderstand my review... I've merged a couple of these. It doesn't need this syntax. You can provide it as `nodejs = nodejs_22` below... example of one https://github.com/NixOS/nixpkgs/pull/477638/changes

> So unless ye have permission to actually merge in the PR would you kindly remove this review.

Not exactly an appropriate response, regardless of a person's privileges involved in a review.
