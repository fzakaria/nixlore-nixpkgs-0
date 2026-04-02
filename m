From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.types: add types.option
Date: Thu, 02 Apr 2026 00:23:14 +0000
Message-ID: <499945.rc3025278587@nixpkgs.nixlore.dev>
In-Reply-To: <499945.patch.7334dd90969d@nixpkgs.nixlore.dev>
References: <499945@nixpkgs.nixlore.dev> <499945.patch.7334dd90969d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499945#discussion_r3025278587
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1180,12 +1180,19 @@ rec {
>        };
>      };
>  
> +  option = mkOptionType {
> +    name = "option";
> +    description = "option";
> +    descriptionClass = "noun";
> +    check = isType "option";

Actually this matches not just declarations, as suggested by the doc (thanks!), but _evaluated_ options as well - the ones enriched by `evalModules`.

We could distinguish them, and I think `opt ? value` would be an ok way to do that, and I think we *should* distinguish them, because these serve pretty different use cases.

One is a declaration, the other the result of `evalModules` a.k.a. part of an `isType "configuration"` and the `options` module argument.

In your example, you should only accept the prior, because the latter (with `value` and the whole shebang) would be a weird error, as things stand.

I think we should call it `optionDeclaration`, and also check `! (opt ? value)`
