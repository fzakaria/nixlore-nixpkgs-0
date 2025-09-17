From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/types: submodule fix description with freeformType
Date: Wed, 17 Sep 2025 16:57:29 +0000
Message-ID: <443134.rc2356148373@nixpkgs.nixlore.dev>
In-Reply-To: <443134.rc2355239046@nixpkgs.nixlore.dev>
References: <443134@nixpkgs.nixlore.dev> <443134.rc2355239046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443134#discussion_r2356148373
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/types.nix b/lib/tests/modules/types.nix
> @@ -21,5 +26,328 @@ in
> [...]
> +      assert (strMatching "[a-z]+").description == "string matching the pattern [a-z]+";
> +      assert
> +        (strMatching "[0-9]{3}-[0-9]{2}-[0-9]{4}").description
> +        == "string matching the pattern [0-9]{3}-[0-9]{2}-[0-9]{4}";
> +      assert (strMatching ".*\\.txt").description == "string matching the pattern .*\\.txt";
> +      assert
> +        (submodule { freeformType = attrsOf int; }).description
> +        == "open submodule of attribute set of signed integer";

The freeformType extends the module somewhat like a union type (not a sum!), but the module can alter the freeformType arbitrarily, intersection, union, or unrelated, e.g. attrsOf str, with an int option.
I only had the prior in mind, but clearly it's not such a great model, because unions are supposed to be symmetrical.
So let's not use these set terms :+1: 

`extending` is also not accurate, because the submodule may alter types, making them unrelated in terms of subtyping, and `extending` suggests subtyping (or Liskov principle in OO terms).

So then I think `open submodule over` remains.
Haven't thought of something nicer. Only `submodule augmenting` came close, but it's not as good.
