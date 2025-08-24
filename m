From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.attrsets.genAttrs': init
Date: Sun, 24 Aug 2025 12:32:14 +0000
Message-ID: <436434.rc2296643063@nixpkgs.nixlore.dev>
In-Reply-To: <436434.patch.301abe827ba5@nixpkgs.nixlore.dev>
References: <436434@nixpkgs.nixlore.dev> <436434.patch.301abe827ba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436434#discussion_r2296643063
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1218,6 +1218,39 @@ rec {
> [...]
> +    `f`
> +
> +    : A function, given the a string s from the list xs, returns a new `nameValuePair`.
> +
> +    # Type
> +
> +    ```
> +    genAttrs' :: [ String ] -> (String -> { name :: String; value :: Any; }) -> AttrSet

the types here are not correct currently. this lambda unlike `genAttrs` would allow for things other then a list of strings. for example

```nix
genAttrs' [ { x = "foo"; y = "baz"; } ] (s: lib.nameValuePair ("x_" + s.x) ("y_" + s.y))
=> { x_foo = "y_baz"; }
```
