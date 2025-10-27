From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: improve docs for 'lib.attrsets.recursiveUpdateUntil'
Date: Mon, 27 Oct 2025 12:39:07 +0000
Message-ID: <454140.rc2465499711@nixpkgs.nixlore.dev>
In-Reply-To: <454140.rc2448727843@nixpkgs.nixlore.dev>
References: <454140@nixpkgs.nixlore.dev> <454140.rc2448727843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454140#discussion_r2465499711
X-GitHub-Login: hsjobeki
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

Hm your suggestion is quite formal and mathematical, which might not fit the style of nixpkgs documentation or be accessible to all users.

I would leave some formals out. for example:

```
      lib.lists.hasPrefix subpath path && subpath != path ->
        !pred subpath (getAttrFromPath subpath lhs) (getAttrFromPath subpath rhs)
```

users can usually infer this from the examples. The same for  "same as `getAttrFromPath path lhs`"?
I appreciate the depth; but i also try to strike a balance between docs accessibility and formal correctness.

What do you think about keeping the core explanation but omitting these specifics?
