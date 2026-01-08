From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.defaultTypeMerge: Fix for functors with no `wrapped` attr
Date: Thu, 08 Jan 2026 14:36:37 +0000
Message-ID: <476219.rc2672609703@nixpkgs.nixlore.dev>
In-Reply-To: <476219.patch.f32c37b88cb1@nixpkgs.nixlore.dev>
References: <476219@nixpkgs.nixlore.dev> <476219.patch.f32c37b88cb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476219#discussion_r2672609703
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/default-type-merge-payload.nix b/lib/tests/modules/default-type-merge-payload.nix
> @@ -0,0 +1,32 @@
> +{ lib, options, ... }:
> +let
> +  foo =
> +    type:

The elemType is typically stored in the `payload.elemType`

functor.type is typically a self reference to the constructor of that type.

Is the differing usage in this test intentional?

I've updated a code snippet if you want to align typical functor usage
```
foo =
   # this is the payload
    { int }@payload: 
     ... 
functor = {
        name = "foo";
        type = foo;
        binOp = a: _b: a;
        # payload just stores the arguments in the functor
        inherit payload;
      };
 ```
 
 remember that typeMerge calls
 
`f.type f.payload`
