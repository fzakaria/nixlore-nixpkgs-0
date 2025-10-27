From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Reapply "splice.nix: make pkgs splicedPackages"
Date: Mon, 27 Oct 2025 10:54:14 +0000
Message-ID: <456138.rc2465223588@nixpkgs.nixlore.dev>
In-Reply-To: <456138@nixpkgs.nixlore.dev>
References: <456138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456138#discussion_r2465223588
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

If we change `self` to be already spliced, do we also need to adjust this, a few lines above?
```
pkgsHostTarget = self; # Not `otherSplices.selfHostTarget`;
```
My understanding is `pkgs<host><target>` package sets are supposed to be un-spliced, otherwise they could get unintentionally shifted when placed into inputs.
