From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Inventree: init pkgs, modules
Date: Fri, 09 Jan 2026 14:07:05 +0000
Message-ID: <478011.rc2676319461@nixpkgs.nixlore.dev>
In-Reply-To: <478011.patch.9b846c356336@nixpkgs.nixlore.dev>
References: <478011@nixpkgs.nixlore.dev> <478011.patch.9b846c356336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478011#discussion_r2676319461
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/inventree.nix b/nixos/modules/services/misc/inventree.nix
> @@ -0,0 +1,321 @@
> [...]
> +    INVENTREE_DB_NAME = "inventree.db";
> +    INVENTREE_SITE_URL = "http://localhost:8000";
> +    INVENTREE_PLUGIN_FILE = "${cfg.dataDir}/data/plugins";
> +  };
> +  manage = pkgs.writeShellScriptBin "inventree-manage" ''
> +    set -o allexport
> +    ${lib.toShellVars env}
> +    ${lib.optionalString (cfg.environmentFile != null) "source ${cfg.environmentFile}"}

```suggestion
    ${lib.optionalString (cfg.environmentFile != null) "source ${cfg.environmentFile}"}
    set +o allexport
```
