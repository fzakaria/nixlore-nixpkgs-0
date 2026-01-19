From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.11] rke2: update all packages
Date: Mon, 19 Jan 2026 02:47:19 +0000
Message-ID: <481167.rc2703046960@nixpkgs.nixlore.dev>
In-Reply-To: <481167.rc2702722793@nixpkgs.nixlore.dev>
References: <481167@nixpkgs.nixlore.dev> <481167.rc2702722793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481167#discussion_r2703046960
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rke2/default.nix b/pkgs/applications/networking/cluster/rke2/default.nix
> @@ -50,6 +52,6 @@ rec {
>    ) extraArgs;
>  
>    # Automatically set by update script
> -  rke2_stable = rke2_1_33;
> +  rke2_stable = rke2_1_34;

I gave this some thought and I think keeping it pinned to one version through a release cycle does make more sense, yeah. Otherwise using `rke2_stable` could pretty easily break multi-node deployments that don't expect it to update with no warning, and because we don't backport new minor versions `rke2_latest` shouldn't change through release cycles already. It'd definitely feel weird if `rke2_stable` was actually *less* stable than `rke2_latest` in that sense.

We probably also need to add some documentation/comment saying changes to the aliases shouldn't be backported, should I make the PR?
