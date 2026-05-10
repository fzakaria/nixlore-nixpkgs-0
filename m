From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.types: small performance improvements
Date: Sun, 10 May 2026 12:28:05 +0000
Message-ID: <517843.rc3214843094@nixpkgs.nixlore.dev>
In-Reply-To: <517843.patch.db9c713393c7@nixpkgs.nixlore.dev>
References: <517843@nixpkgs.nixlore.dev> <517843.patch.db9c713393c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517843#discussion_r3214843094
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -873,7 +880,7 @@ rec {
>                else
>                  # Filtering makes the merge function more strict
>                  # Meaning it is less lazy
> -                filterAttrs (n: v: v.optionalValue ? value) (
> +                filterAttrValues (v: v.optionalValue ? value) (

👍  I really want this lib function :P i have my own variant of this too, to avoid lazyness footguns.
Lets do it in another PR though
