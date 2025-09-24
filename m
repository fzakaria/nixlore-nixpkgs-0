From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.ron: init
Date: Wed, 24 Sep 2025 20:46:04 +0000
Message-ID: <440544.rc2377040266@nixpkgs.nixlore.dev>
In-Reply-To: <440544.patch.350399c39052@nixpkgs.nixlore.dev>
References: <440544@nixpkgs.nixlore.dev> <440544.patch.350399c39052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440544#discussion_r2377040266
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/ron.nix b/lib/ron.nix
> @@ -0,0 +1,724 @@
> [...]
> +    This function parses RON format strings and converts them to equivalent Nix data structures.
> +    It supports various RON types including primitives, collections, optionals, enums, structs, and tuples.
> +
> +    Special RON types are represented as attribute sets with a `_type` field:
> +    - Optional values: `{ _type = "ron-optional"; value = ...; }`
> +    - Characters: `{ _type = "ron-char"; value = "c"; }`
> +    - Enums: `{ _type = "ron-enum"; variant = "..."; value = [...]; }`
> +    - Maps: `{ _type = "ron-map"; value = [{ key = ...; value = ...; }, ...]; }`

Similarly, but less footgun-y

```suggestion
    - Maps: `{ _type = "ron-map"; attrs = [{ key = ...; value = ...; }, ...]; }`
```
