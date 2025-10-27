From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Reapply "splice.nix: make pkgs splicedPackages"
Date: Mon, 27 Oct 2025 19:45:41 +0000
Message-ID: <456138.rc2466883372@nixpkgs.nixlore.dev>
In-Reply-To: <456138.rc2465223588@nixpkgs.nixlore.dev>
References: <456138@nixpkgs.nixlore.dev> <456138.rc2465223588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456138#discussion_r2466883372
X-GitHub-Login: emilazy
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

This doesn’t add the splices to the defined `self`, it just passes in the spliced packages to the scope’s function. The spliced packages were already accessible through `self.callPackage`, but not when using `self` directly – analogous to how packages in `all-packages.nix` aren’t from `__splicedPackages`.

(Admittedly though this means that `f = self: { …; foo = self.bar; }` would insert splices into the resulting `self` and therefore into its `selfHostTarget` – maybe that’s why it was not done?)
