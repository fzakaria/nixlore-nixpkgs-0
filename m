From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.submoduleWith: prevent duplication from reimport
Date: Fri, 03 Apr 2026 10:03:42 +0000
Message-ID: <506165.rc3032272077@nixpkgs.nixlore.dev>
In-Reply-To: <506165.rc3032036636@nixpkgs.nixlore.dev>
References: <506165@nixpkgs.nixlore.dev> <506165.rc3032036636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506165#discussion_r3032272077
X-GitHub-Login: BirdeeHub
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

Well, we do know that the most recent one will always be the first one in the list, due to how this merge function is defined.

In module de-duplication, would the order that is done in cause the first provided instance (the most recent submodule option it was imported in) to win consistently?
