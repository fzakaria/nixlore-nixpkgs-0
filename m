From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: cleanup after bump of minver
Date: Fri, 22 Aug 2025 17:33:13 +0000
Message-ID: <433101.rc2294285595@nixpkgs.nixlore.dev>
In-Reply-To: <433101.rc2294244606@nixpkgs.nixlore.dev>
References: <433101@nixpkgs.nixlore.dev> <433101.rc2294244606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433101#discussion_r2294285595
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -285,18 +285,9 @@ rec {
> [...]
> -            else if !isFunction fn then
> -              toString (lib.filesystem.resolveDefaultNix fn)
> -            else
> -              "<unknown location>";
>          in
>          "Function called without required argument \"${arg}\" at "
> -        + "${loc'}${prettySuggestions (getSuggestions arg)}";
> +        + "${loc.file}:${loc.line}${prettySuggestions (getSuggestions arg)}";

That looks like a string to me:

```
nix-repl> builtins.unsafeGetAttrPos "meta" hello
{
  column = 17;
  file = "[...]/pkgs/stdenv/generic/make-derivation.nix";
  line = 881;
}
```
