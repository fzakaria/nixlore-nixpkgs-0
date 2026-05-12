From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/keycloak: Add option for configuring a vault
Date: Tue, 12 May 2026 23:55:41 +0000
Message-ID: <513785.rc3230542000@nixpkgs.nixlore.dev>
In-Reply-To: <513785.patch.8843bbe07e77@nixpkgs.nixlore.dev>
References: <513785@nixpkgs.nixlore.dev> <513785.patch.8843bbe07e77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513785#discussion_r3230542000
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -148,6 +148,20 @@ in
>          '';
>        };
>  
> +      vault = lib.mkOption {
> +        type = lib.types.nullOr (lib.types.attrsOf lib.types.path);

The other path-typed secret options in this module (`sslCertificate`, `sslCertificateKey`, `database.caCert`) run through `assertStringPath` to reject literal Nix paths that would otherwise be copied world-readable into /nix/store. Could we do the same here? Without it the following leaks the secret into the store:

```nix
services.keycloak.vault.master_smtpPassword = ./smtp-secret;
```
