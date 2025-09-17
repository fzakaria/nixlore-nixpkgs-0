From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/types: submodule fix description with freeformType
Date: Wed, 17 Sep 2025 17:18:39 +0000
Message-ID: <443134.rc2356205591@nixpkgs.nixlore.dev>
In-Reply-To: <443134.rc2355239046@nixpkgs.nixlore.dev>
References: <443134@nixpkgs.nixlore.dev> <443134.rc2355239046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443134#discussion_r2356205591
X-GitHub-Login: MattSturgeon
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

While I appreciate the effort to use accurate terminology, I'd caution against getting overly technical in option-type descriptions, as these are _very_ user-facing and are consumed by users with _all_ levels of experience.

I think the original "open submodule **of** attribute set of signed integer" is fine, but I appreciate if you want to avoid the inaccuracy.

Some alternative ideas to throw at the proverbial wall:

```suggestion
        == "submodule or attribute set of signed integer";
```
(could be confused with an `either` union)

```suggestion
        == "open submodule permitting attribute set of signed integer";
```


```suggestion
        == "freeform submodule of attribute set of signed integer";
```

```suggestion
        == "freeform submodule allowing attribute set of signed integer";
```

```suggestion
        == "freeform submodule using attribute set of signed integer";
```

```suggestion
        == "open submodule using attribute set of signed integer";
```
