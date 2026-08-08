From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.attrsets: performance improvements
Date: Sat, 08 Aug 2026 08:00:55 +0000
Message-ID: <523872.rc3740299291@nixpkgs.nixlore.dev>
In-Reply-To: <523872.patch.442c1d929674@nixpkgs.nixlore.dev>
References: <523872@nixpkgs.nixlore.dev> <523872.patch.442c1d929674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523872#discussion_r3740299291
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1153,7 +1158,7 @@ rec {
>      mapAttrsRecursive :: ([String] -> a -> b) -> AttrSet -> AttrSet
>      ```
>    */
> -  mapAttrsRecursive = f: set: mapAttrsRecursiveCond (as: true) f set;
> +  mapAttrsRecursive = mapAttrsRecursiveCond (as: true);

Simple reduction
