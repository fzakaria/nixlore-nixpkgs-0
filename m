From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/types: submodule fix description with freeformType
Date: Wed, 17 Sep 2025 11:44:19 +0000
Message-ID: <443134.rc2355239046@nixpkgs.nixlore.dev>
In-Reply-To: <443134.patch.35cb0d92d8d6@nixpkgs.nixlore.dev>
References: <443134@nixpkgs.nixlore.dev> <443134.patch.35cb0d92d8d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443134#discussion_r2355239046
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

This seems to describe a wildcard-like feature, an individual item type, but it's more of a union type.
```suggestion
        == "open submodule over attribute set of signed integer";
```

```suggestion
        == "union of submodule and attribute set of signed integer";
```
