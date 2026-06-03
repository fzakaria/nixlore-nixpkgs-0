From: "Kirottu" <Kirottu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/keycloak: Add option for configuring a vault
Date: Wed, 03 Jun 2026 06:26:29 +0000
Message-ID: <513785.rc3346371830@nixpkgs.nixlore.dev>
In-Reply-To: <513785.rc3345779740@nixpkgs.nixlore.dev>
References: <513785@nixpkgs.nixlore.dev> <513785.rc3345779740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513785#discussion_r3346371830
X-GitHub-Login: Kirottu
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

Done
