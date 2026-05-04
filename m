From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: import attrsets with `.outPath` as paths
Date: Mon, 04 May 2026 10:55:56 +0000
Message-ID: <509749.rc3181010531@nixpkgs.nixlore.dev>
In-Reply-To: <509749.patch.f2d736634644@nixpkgs.nixlore.dev>
References: <509749@nixpkgs.nixlore.dev> <509749.patch.f2d736634644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509749#discussion_r3181010531
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -420,7 +420,12 @@ let
> [...]
>            unifyModuleSyntax fallbackFile fallbackKey (applyModuleArgs fallbackKey m args)
> -        else if isAttrs m then
> +        # If an attrset has an `outPath` member, it should be processed as a path and
> +        # not a set, since that is how the nix language treats it for most purposes
> +        # (concatenation, interpolation, toString, import, etc.).
> +        # This allows, for example, to use derivations in imports without either
> +        # turning them into a string, or explicitely using .outPath on them.
> +        else if isAttrs m && !(m ? outPath) then

> For instance, the following expression:
> 
> ```nix
> nix-repl> n = nixos {};
> nix-repl> (lib.evalModules { modules = [ n.options.services.postgresql.dataDir ]; }).config
> ```
> 
> This currently results in a reasonable error message:
> ```
> [...]
>        error: Expected a module, but found a value of type "option".
>        A module is typically loaded by adding it to the imports = [ ... ]; attribute of an existing module, or in the modules = [ ... ]; argument of various functions.
>        Please make sure that each of the list items is a module, and not a different kind of value.
> ```
> 
> but in the new situation with `__toString` support, this would result in:
> 
> ```
> [...]
>        error: string 'services.postgresql.dataDir' doesn't represent an absolute path
> ```

This is fixable without having to compromise on `__toString` support by flipping around the logic in this if switch a bit.

Though we can also always add support for `__toString` later if the need arises.
