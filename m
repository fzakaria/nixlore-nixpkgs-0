From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.submoduleWith: prevent duplication from reimport
Date: Fri, 03 Apr 2026 08:45:48 +0000
Message-ID: <506165.rc3032036636@nixpkgs.nixlore.dev>
In-Reply-To: <506165.patch.6f4b8b17a07e@nixpkgs.nixlore.dev>
References: <506165@nixpkgs.nixlore.dev> <506165.patch.6f4b8b17a07e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506165#discussion_r3032036636
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1299,7 +1301,14 @@ rec {
> [...]
>            let
>              configuration = base.extendModules {
> -              modules = [ { _module.args.name = last loc; } ] ++ allModules defs;
> +              modules = [
> +                rec {
> +                  _file = ./types.nix;
> +                  key = "${_file}:set-name";
> +                  _module.args.name = last loc;

Unfortunately this is unsound. By deduplicating this module, the module system will effectively pick an arbitrary `name`.

Arbitrary is a problem, because as the module system is meant to be declarative, we need to minimize the impact of module ordering. To this end, we never make claims involving module ordering, and we try to limit its impact to more-or-less unavoidable things like the merging of `listOf`.
Furthermore we've left a decade+ old quirk in place that makes it hard to define and work with the order.

In this particular case, it would be unclear what the value of `name` would be.
I imagine the way this would play out is you'd get the modules from a submodule at one location, and then use it in a different place. Each has a different name, and it'd be unclear which will be picked.
