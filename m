From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/traefik: refactor, add `plugins` option, add documentation
Date: Tue, 26 Aug 2025 16:25:56 +0000
Message-ID: <437073.rc2301524182@nixpkgs.nixlore.dev>
In-Reply-To: <437073.patch.f866bd2dba57@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev> <437073.patch.f866bd2dba57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073#discussion_r2301524182
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchtraefikplugin/default.nix b/pkgs/build-support/fetchtraefikplugin/default.nix
> @@ -0,0 +1,59 @@
> +{
> +  lib,
> +  fetchzip,
> +  traefik,
> +}:
> +
> +lib.extendMkDerivation {

Does this work? When I tried your example from #436805 I get the following:

```nix
with import ./. { };

fetchTraefikPlugin {
  plugin = "badger";
  owner = "fosrl";
  version = "1.2.0";
  hash = "";

  meta = {
    description = "Traefik plugin that handles authentication for Pangolin resources";
    homepage = "https://plugins.traefik.io/plugins/676da7c6eaa878daeef9c7e9/fossorial-badger";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [
      jackr
      sigmasquadron
    ];
  };
}
```

```
$ nix-build --show-trace t.nix                                                                                                                                   wip-traefik-plugins
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at /Users/philip/Code/github.com/philiptaron/nixpkgs/master/t.nix:3:1:
            2|
            3| fetchTraefikPlugin {
             | ^
            4|   plugin = "badger";

       … from call site
         at /Users/philip/Code/github.com/philiptaron/nixpkgs/master/lib/trivial.nix:989:5:
          988|     # TODO: Should we add call-time "type" checking like built in?
          989|     __functor = self: f;
             |     ^
          990|     __functionArgs = args;

       … while calling anonymous lambda
         at /Users/philip/Code/github.com/philiptaron/nixpkgs/master/lib/customisation.nix:826:9:
          825|       (
          826|         fpargs:
             |         ^
          827|         transformDrv (

       … from call site
         at /Users/philip/Code/github.com/philiptaron/nixpkgs/master/lib/customisation.nix:827:9:
          826|         fpargs:
          827|         transformDrv (
             |         ^
          828|           constructDrv (extendsWithExclusion excludeDrvArgNames extendDrvArgs (toFunction fpargs))

       … while calling 'id'
         at /Users/philip/Code/github.com/philiptaron/nixpkgs/master/lib/trivial.nix:40:8:
           39|   */
           40|   id = x: x;
             |        ^
           41|

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /Users/philip/Code/github.com/philiptaron/nixpkgs/master/lib/customisation.nix:828:11:
          827|         transformDrv (
          828|           constructDrv (extendsWithExclusion excludeDrvArgNames extendDrvArgs (toFunction fpargs))
             |           ^
          829|         )

       … from call site
         at /Users/philip/Code/github.com/philiptaron/nixpkgs/master/lib/trivial.nix:989:5:
          988|     # TODO: Should we add call-time "type" checking like built in?
          989|     __functor = self: f;
             |     ^
          990|     __functionArgs = args;

       … while evaluating the value passed for the lambda argument
         at /Users/philip/Code/github.com/philiptaron/nixpkgs/master/pkgs/build-support/fetchzip/default.nix:17:1:
           16|
           17| {
             | ^
           18|   url ? "",

       error: expected a set but found a function: «lambda extendsWithExclusion @ /Users/philip/Code/github.com/philiptaron/nixpkgs/master/lib/customisation.nix:810:30»
```
