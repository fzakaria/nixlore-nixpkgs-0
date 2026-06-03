From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/keycloak: Add option for configuring a vault
Date: Wed, 03 Jun 2026 03:47:48 +0000
Message-ID: <513785.rc3345783766@nixpkgs.nixlore.dev>
In-Reply-To: <513785.patch.8843bbe07e77@nixpkgs.nixlore.dev>
References: <513785@nixpkgs.nixlore.dev> <513785.patch.8843bbe07e77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513785#discussion_r3345783766
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -751,14 +769,20 @@ in
>            // lib.optionalAttrs (cfg.initialAdminPassword != null) {
>              KC_BOOTSTRAP_ADMIN_USERNAME = "admin";
>              KC_BOOTSTRAP_ADMIN_PASSWORD = cfg.initialAdminPassword;
> +          }
> +          // lib.optionalAttrs (cfg.vault != null) {

This guard is just `cfg.vault != null`, while `vaultType` (L539), `LoadCredential` (L783) and the script (L819) all use `cfg.vault != null && cfg.vault != { }`. You should probably factor `hasVault = cfg.vault != null && cfg.vault != { };` into the `let` and reuse it at L539/L773/L783/L819
