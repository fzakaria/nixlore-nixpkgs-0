From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] types.attrList: init
Date: Thu, 07 May 2026 11:50:37 +0000
Message-ID: <510698.rc3201181285@nixpkgs.nixlore.dev>
In-Reply-To: <510698.patch.f1b62fdc4ebb@nixpkgs.nixlore.dev>
References: <510698@nixpkgs.nixlore.dev> <510698.patch.f1b62fdc4ebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510698#discussion_r3201181285
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -494,6 +494,47 @@ Composed types are types that take a type as parameter. `listOf
> [...]
> +
> +    Definitions can be provided in two formats, which may be mixed via `lib.mkMerge`, `imports`, etc:
> +
> +    - **List format**: `[ { a = 1; } { b = 2; } ]` — each element must be a single-attribute attribute set.
> +      Elements may be wrapped in `lib.mkOrder` (or `lib.mkBefore`/`lib.mkAfter`) to control ordering;
> +      unwrapped elements use the default order priority.
> +
> +    - **Attribute set format**: `{ a = lib.mkOrder 100 1; b = 2; }` — each name-value pair becomes a single-attribute attribute set in the output.

I think we are missing a usage example here.

its a bit hard to reason about ordering via imports because they depend on the import tree and definition ordering internals. 

I am afraid one would expect definition ordering as stable api.

```
{
        # ordering
        args = [
          { b = "3"; }
          { a = "4"; }
        ];
        imports = [
          {
            args.d = "1";
          }
        ];
      }
      {
        args.c = "2";
      }
```

We could state that in the docs. Like: `Ordering is not guaranteed unless specified with mkOrder` 

Then we give an example of 3 groups (mkBefore / default / mkAfter)

- All `mkBefore` are grouped together, ordering within is not guaranteed. The only guarantee we give is that they appear before the default ordering. I think this could be more clear through an example.
