From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: cleanup after bump of minver
Date: Fri, 22 Aug 2025 17:11:46 +0000
Message-ID: <433101.rc2294244606@nixpkgs.nixlore.dev>
In-Reply-To: <433101.patch.dd435697b314@nixpkgs.nixlore.dev>
References: <433101@nixpkgs.nixlore.dev> <433101.patch.dd435697b314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433101#discussion_r2294244606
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

Looks like this change doesn't quite work, yet. The error message in https://github.com/NixOS/nixpkgs/actions/runs/17161276034/job/48690946895 is:

```
       … while evaluating a path segment
         at /nix/store/jabhxzs8rhw9gv4y7vlz4qrd85rsi9qv-source/lib/customisation.nix:290:24:
          289|         "Function called without required argument \"${arg}\" at "
          290|         + "${loc.file}:${loc.line}${prettySuggestions (getSuggestions arg)}";
             |                        ^
          291|

       error: cannot coerce an integer to a string: 9
```
