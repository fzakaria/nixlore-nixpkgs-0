From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: improve docs for 'lib.attrsets.recursiveUpdateUntil'
Date: Tue, 21 Oct 2025 15:21:02 +0000
Message-ID: <454140.rc2448746143@nixpkgs.nixlore.dev>
In-Reply-To: <454140.rc2448727843@nixpkgs.nixlore.dev>
References: <454140@nixpkgs.nixlore.dev> <454140.rc2448727843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454140#discussion_r2448746143
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1628,26 +1628,29 @@ rec {
> [...]
>      # Inputs
>  
>      `pred`
>  
> -    : Predicate, taking the path to the current attribute as a list of strings for attribute names, and the two values at that path from the original arguments.
> +    : Predicate function (`path -> lhs -> rhs -> Bool`)
> +
> +      taking the path to the current attribute as a list of strings for attribute names, and the two values at that path from the original arguments.

Or maybe the `getAttrFromPath` equalities and the last property can be listed together as given preconditions for `pred`.
Keeps the formalized descriptions separate from the prose, might be easier to read?
