From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.submoduleWith: prevent duplication from reimport
Date: Tue, 14 Apr 2026 20:48:06 +0000
Message-ID: <506165.rc3082391738@nixpkgs.nixlore.dev>
In-Reply-To: <506165.rc3032036636@nixpkgs.nixlore.dev>
References: <506165@nixpkgs.nixlore.dev> <506165.rc3032036636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506165#discussion_r3082391738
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

I agree we should not implement my PR for these reasons. I used _prefix and mkOverride 99 to solve my problem. Thank you for your insights.
