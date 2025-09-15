From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lovely-injector: fix compilation with rustc 1.89.0
Date: Mon, 15 Sep 2025 10:48:47 +0000
Message-ID: <441266.rc2348598073@nixpkgs.nixlore.dev>
In-Reply-To: <441266.rc2337151041@nixpkgs.nixlore.dev>
References: <441266@nixpkgs.nixlore.dev> <441266.rc2337151041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441266#discussion_r2348598073
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lovely-injector/package.nix b/pkgs/by-name/lo/lovely-injector/package.nix
> @@ -8,17 +9,29 @@
>  }:
>  let
>    version = "0.7.1";
> +
> +  # retour-rs PR #67 (unmerged) fixes compilation with rustc 1.89.0
> +  retourPatch = fetchpatch {
> +    url = "https://patch-diff.githubusercontent.com/raw/Hpmason/retour-rs/pull/67.patch";

~~Such commits can get gc-ed by github. Nixpkgs policy is to vendor such patches.~~

Actually the PR is now merged, so we can refer to the commit itself.
https://github.com/Hpmason/retour-rs/commit/0b472e63329c98d29cb103e673a720b7ffd4e855.patch
