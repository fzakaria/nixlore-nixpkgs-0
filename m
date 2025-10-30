From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.overriding: refactor and allow non-bool expected value
Date: Thu, 30 Oct 2025 12:33:23 +0000
Message-ID: <456848.rc2477928866@nixpkgs.nixlore.dev>
In-Reply-To: <456848.patch.ffca1c4197f5@nixpkgs.nixlore.dev>
References: <456848@nixpkgs.nixlore.dev> <456848.patch.ffca1c4197f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456848#discussion_r2477928866
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
> @@ -309,14 +309,34 @@ let
> [...]
> +    done
>    ''
> -  + lib.concatMapAttrsStringSep "\n" (
> -    name: t:
> -    "([[ ${lib.boolToString t.expr} == ${lib.boolToString t.expected} ]] && echo '${name} success') || (echo '${name} fail' && exit 1)"
> -  ) tests;
> -}
> +  + lib.optionalString (!(lib.all lib.id (lib.attrValues finalAttrs.testResults))) ''

Alternatively, this `all` could be flipped to an `any`:

```suggestion
  + lib.optionalString (lib.any (v: !v) (lib.attrValues finalAttrs.testResults)) ''
```

that way we can avoid the outer `!` negation
