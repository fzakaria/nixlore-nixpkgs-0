From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] types.attrList: init
Date: Thu, 07 May 2026 15:48:41 +0000
Message-ID: <510698.rc3202793965@nixpkgs.nixlore.dev>
In-Reply-To: <510698.patch.ae142b573887@nixpkgs.nixlore.dev>
References: <510698@nixpkgs.nixlore.dev> <510698.patch.ae142b573887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510698#discussion_r3202793965
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -798,6 +805,174 @@ rec {
> [...]
> +      getSubModules = elemType.getSubModules;
> +      substSubModules =
> +        m:
> +        attrListWith {
> +          inherit asAttrs mergeAttrValues;
> +          elemType = elemType.substSubModules m;
> +        };
> +      functor = elemTypeFunctor name { inherit elemType; } // {

Do we need type merging?  I'm asking because this logic doesn't seem right. conflicting `asAttrs` would not be detected, it must be passed to the functor as:

`elemTypeFunctor name { inherit elemType asAttrs mergeAttrsValue; }`

We probably need a custom `binOp` to merge `asAttrs`  and `mergeAttrsValue`  function.
But the question is how should the merge functions be merged? It might be fine to leave out type merging in the first PR

```nix
      {
        options.args = mkOption {
          type = types.attrListWith { elemType = types.submodule { x }; asAttrs = true;  merge = id; };
        };
      }
      {
        options.args = mkOption {
          type = types.attrListWith { elemType = types.submodule { y }; asAttrs = false; merge = fancy; };
        };
      }
-> ?
```
