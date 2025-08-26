From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/traefik: refactor, add `plugins` option, add documentation
Date: Tue, 26 Aug 2025 13:09:19 +0000
Message-ID: <437073.rc2300942336@nixpkgs.nixlore.dev>
In-Reply-To: <437073.rc2300799426@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev> <437073.rc2300799426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073#discussion_r2300942336
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -119,6 +128,10 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> +    services.traefik.staticConfigOptions.experimental.localPlugins = listToAttrs (
> +      map (plugin: nameValuePair plugin.pname { inherit (plugin) moduleName; }) cfg.plugins
> +    );

this will fail on `plugin.pname` using the current default example: 
```
{
  lib,
  fetchTraefikPlugin,
}:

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
is it better to make `pname` manditiory, or use  `... nameValuePair plugin.pname or plugin.plugin` ?
