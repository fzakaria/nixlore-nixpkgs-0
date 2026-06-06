From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.attrsets.mergeAttrsList: small arithmetic performance improvements
Date: Sat, 06 Jun 2026 18:30:39 +0000
Message-ID: <528677.rc3368019881@nixpkgs.nixlore.dev>
In-Reply-To: <528677.patch.2d99119aa0e6@nixpkgs.nixlore.dev>
References: <528677@nixpkgs.nixlore.dev> <528677.patch.2d99119aa0e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528677#discussion_r3368019881
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1612,13 +1612,14 @@ rec {
> [...]
> +        else
>            # If there's at least 2 elements, split the range in two, recurse on each part and merge the result
>            # The invariant is satisfied because each half will have at least 1 element
> -          binaryMerge start (start + (end - start) / 2) // binaryMerge (start + (end - start) / 2) end
> -        else
> -          # Otherwise there will be exactly 1 element due to the invariant, in which case we just return it directly
> -          elemAt list start;
> +          binaryMerge start ((start + end) / 2) // binaryMerge ((start + end) / 2) end;

sneaky floor, maybe worth adding a comment, if we touch it anyways.
