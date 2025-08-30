From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/treefmt: add nixf-diagnose
Date: Sat, 30 Aug 2025 18:12:23 +0000
Message-ID: <438559.rc2312045570@nixpkgs.nixlore.dev>
In-Reply-To: <438559.rc2311929158@nixpkgs.nixlore.dev>
References: <438559@nixpkgs.nixlore.dev> <438559.rc2311929158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438559#discussion_r2312045570
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -395,7 +395,7 @@ rec {
>        outputs = drv.outputs or [ "out" ];
>  
>        commonAttrs =
> -        drv // (listToAttrs outputsList) // ({ all = map (x: x.value) outputsList; }) // passthru;
> +        drv // (listToAttrs outputsList) // { all = map (x: x.value) outputsList; } // passthru;

Can be, though perhaps shouldn't be; in this example, if the type of `outputsList` changes so that its elements no longer contain a `value` attribute, the result of `map (x: x.value) outputsList` will error when an element is accessed (good), while the result of `catAttrs "value" outputsList` will be `[ ]` (bad).
