From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.options: add `mkEnabledOption`
Date: Tue, 18 Aug 2026 17:55:17 +0000
Message-ID: <553735.c5332029172@nixpkgs.nixlore.dev>
In-Reply-To: <553735@nixpkgs.nixlore.dev>
References: <553735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553735#issuecomment-5332029172
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I also meant by `mkOption`-input safe

I think it goes further than the type of each argument itself, since you can't extend it to take as many arguments as `mkOption` accepts, and as such you need to `// { ... }` on it

I consider

> I just don't see a problem with `// { default = true; }`

> issues, like lack of type-checking

As a contradiction in this regard

Even tough I agree any `mkEnableOption` should be made extensible and be schema-safe (I couldn't find any better name for it)

---

```nix
mkBoolOption =
  {
    name,
    descriptionVerb ? "enable",
    extraDescription ? "",
    default ? false,
    example ? !default,
    ...
  }@attrs:
  mkOption (
    (removeAttrs attrs [ "name" "descriptionVerb" "extraDescription" ])
    // {
      inherit default example;
      type = attrs.type or lib.types.bool;
      description =
        attrs.description or (
          "Whether to ${descriptionVerb} ${name}."
          + optionalString (extraDescription != "") "\n${extraDescription}"
        );
    }
  );
```
