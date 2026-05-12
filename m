From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/keycloak: Add option for configuring a vault
Date: Tue, 12 May 2026 23:58:22 +0000
Message-ID: <513785.rc3230550508@nixpkgs.nixlore.dev>
In-Reply-To: <513785.patch.8843bbe07e77@nixpkgs.nixlore.dev>
References: <513785@nixpkgs.nixlore.dev> <513785.patch.8843bbe07e77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513785#discussion_r3230550508
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -148,6 +148,20 @@ in
> [...]
>        };
>  
> +      vault = lib.mkOption {
> +        type = lib.types.nullOr (lib.types.attrsOf lib.types.path);
> +        default = null;
> +        description = ''
> +          Secrets that will available to Keycloak inside the file vault.
> +          The `keycloak` user must have read access to the secret files.

The unit runs with `DynamicUser = true`, so there's no persistent keycloak user/group to chown to ahead of time, instead the UID is allocated transiently per start. In practice users need either filesystem ACLs or `SupplementaryGroups=` plus a static group with read on the secret file. Could you mention this here?
