From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.meta-types: add binary either/both combinators
Date: Fri, 03 Jul 2026 00:28:32 +0000
Message-ID: <537659.rc3516765844@nixpkgs.nixlore.dev>
In-Reply-To: <537659.patch.45ecf43c516f@nixpkgs.nixlore.dev>
References: <537659@nixpkgs.nixlore.dev> <537659.patch.45ecf43c516f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537659#discussion_r3516765844
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta-types.nix b/lib/meta-types.nix
> @@ -145,7 +147,11 @@ lib.fix (self: {
>      in
>      {
>        name = "union<${concatStringsSep "," (map (t: t.name) types)}>";
> -      verify = v: any (func: func v) funcs;
> +      # Composed once at construction to avoid a closure allocation and an `any` primop call per verification.
> +      verify = foldl' (

This will require iterating through all elements, even if the first one evaluated to false.

Looking at `check-meta`, all of our calls are done with two elements. How about we just add a `types.either` and use it in `check-meta.nix`?
