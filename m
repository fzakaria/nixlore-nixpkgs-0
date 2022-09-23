From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] types: Fix path.check for cleanSourceWith output
Date: Fri, 23 Sep 2022 10:54:01 +0000
Message-ID: <64691.rc978510011@nixpkgs.nixlore.dev>
In-Reply-To: <64691.patch.536bbbfbeeab@nixpkgs.nixlore.dev>
References: <64691@nixpkgs.nixlore.dev> <64691.patch.536bbbfbeeab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64691#discussion_r978510011
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -243,7 +243,7 @@ rec {
>      path = mkOptionType {
>        name = "path";
>        # Hacky: there is no ‘isPath’ primop.
> -      check = x: builtins.substring 0 1 (toString x) == "/";
> +      check = x: builtins.substring 0 1 (toString (x.origSrc or x)) == "/";

Perhaps something like this, for a more general and decoupled solution. Needs a new attr in cleanSource and friends.

```suggestion
      check = x: x._isPath or builtins.substring 0 1 (toString x) == "/";
```
