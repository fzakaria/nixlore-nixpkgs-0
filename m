From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.ron: init
Date: Wed, 24 Sep 2025 20:45:30 +0000
Message-ID: <440544.rc2377039091@nixpkgs.nixlore.dev>
In-Reply-To: <440544.patch.350399c39052@nixpkgs.nixlore.dev>
References: <440544@nixpkgs.nixlore.dev> <440544.patch.350399c39052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440544#discussion_r2377039091
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/ron.nix b/lib/ron.nix
> @@ -0,0 +1,724 @@
> [...]
> +
> +    This function parses RON format strings and converts them to equivalent Nix data structures.
> +    It supports various RON types including primitives, collections, optionals, enums, structs, and tuples.
> +
> +    Special RON types are represented as attribute sets with a `_type` field:
> +    - Optional values: `{ _type = "ron-optional"; value = ...; }`
> +    - Characters: `{ _type = "ron-char"; value = "c"; }`
> +    - Enums: `{ _type = "ron-enum"; variant = "..."; value = [...]; }`

- It's common to have one value, and then `value` could be confused for _the_ value instead of a list of them
- `v: v.value` can not easily be generalized over for arbitary `ron` values `v`, so there's not much value in having a common identifier

```suggestion
    - Enums: `{ _type = "ron-enum"; variant = "..."; values = [...]; }`
```
