From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/keycloak: Add option for configuring a vault
Date: Wed, 03 Jun 2026 03:46:13 +0000
Message-ID: <513785.rc3345779740@nixpkgs.nixlore.dev>
In-Reply-To: <513785.patch.8843bbe07e77@nixpkgs.nixlore.dev>
References: <513785@nixpkgs.nixlore.dev> <513785.patch.8843bbe07e77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513785#discussion_r3345779740
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -148,6 +148,23 @@ in
>          '';
>        };
>  
> +      vault = lib.mkOption {
> +        type = nullOr (lib.types.attrsOf path);
> +        apply = value: builtins.mapAttrs (name: value: assertStringPath name value) value;

```suggestion
        apply = lib.mapNullable (builtins.mapAttrs (name: assertStringPath "vault.${name}"));
```

`apply` runs on the resolved value including the `default = null`, and `builtins.mapAttrs` throws on `null`. Since `cfg.vault` is forced unconditionally when the service is enabled, this breaks every keycloak config that doesn't set `vault`. It isn't caught because the only test node sets `vault`

Also, passing the bare attr name as the first arg makes the thrown message read `services.keycloak.master_test:` instead of the real path `services.keycloak.vault.master_test:`
