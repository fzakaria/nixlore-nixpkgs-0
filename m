From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.attrsets: performance improvements
Date: Mon, 25 May 2026 15:44:33 +0000
Message-ID: <523872.rc3298988627@nixpkgs.nixlore.dev>
In-Reply-To: <523872.patch.442c1d929674@nixpkgs.nixlore.dev>
References: <523872@nixpkgs.nixlore.dev> <523872.patch.442c1d929674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523872#discussion_r3298988627
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -332,8 +332,23 @@ rec {
> [...]
> +            attr = elemAt attrPath n;
> +          in
> +          if s ? ${attr} then
> +            getAttrFromPath' (n + 1) s.${attr}
> +          else
> +            abort ("cannot find attribute '" + concatStringsSep "." attrPath + "'");
> +    in
> +    getAttrFromPath' 0;

is this essentially inlining of the `attrByPath` function?
I think*dry* (avoid repetition of the same code) still exists for maintenance reasons.

```nix
 attrByPath =
    attrPath: default: set:
    let
      lenAttrPath = length attrPath;
      attrByPath' =
        n: s: if n == lenAttrPath then
            s
          else
            (
              let
                attr = elemAt attrPath n;
              in
              if s ? ${attr} then attrByPath' (n + 1) s.${attr} else default
           );
        
    in
    attrByPath' 0 set;
```
