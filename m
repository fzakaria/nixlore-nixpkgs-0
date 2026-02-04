From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Inventree: init pkgs, modules
Date: Wed, 04 Feb 2026 11:13:28 +0000
Message-ID: <478011.rc2763471592@nixpkgs.nixlore.dev>
In-Reply-To: <478011.patch.9b846c356336@nixpkgs.nixlore.dev>
References: <478011@nixpkgs.nixlore.dev> <478011.patch.9b846c356336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478011#discussion_r2763471592
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/inventree.nix b/nixos/modules/services/misc/inventree.nix
> @@ -0,0 +1,485 @@
> [...]
> +        with lib.types;
> +        attrsOf (
> +          nullOr (oneOf [
> +            path
> +            str
> +          ])
> +        );
> +      default = {

Reposting this comment, since github doesn't allow me to properly link to the already resolved comment

The way it is defined here, the settings `default` has lower priority, which means it doesn't not merge with the users settings defined via `config`. This means as soon as the user defines anything under `settings`, all defaults will be ignored.

Instead, you should define your defaults under `config` in order for it to have normal priority which allows merging. Instead of defining the whole `settings` attrset as low priority, define individual settings keys as lower priority:
```
{
  config = {
    services.inventree.settings = {
      INVENTREE_CONFIG_FILE = lib.mkDefault "${cfg.dataDir}/config/config.yaml";
      ...
    };
  };
}
```

This way the whole settings attrs itself has normal priority, but the individual keys have lower (default) prio.

This should then be the single source of truth, and `env` should be removed.
