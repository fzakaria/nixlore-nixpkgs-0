From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Reapply "splice.nix: make pkgs splicedPackages"
Date: Mon, 27 Oct 2025 23:26:18 +0000
Message-ID: <456138.rc2467423588@nixpkgs.nixlore.dev>
In-Reply-To: <456138.rc2465223588@nixpkgs.nixlore.dev>
References: <456138@nixpkgs.nixlore.dev> <456138.rc2465223588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456138#discussion_r2467423588
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -726,7 +726,7 @@ rec {
>          pkgsTargetTarget = otherSplices.selfTargetTarget;
>        };
>        spliced = extra spliced0 // spliced0 // keep self;
> -      self = f self // {
> +      self = f spliced0 // {

It doesn't feel to me like this can be avoided with the way splicing works though.

What if we kept `self = f self // ...` and instead made `makeScopeWithSplicing'` return `spliced0`? There's quite a bit more that would need to change in that function, but it would sort of mimic what was done to `pkgs` where `pkgs` to the outside was redefined to `splicedPackages`.
