From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/authelia: Make secrets available to the service even if not readable by the authelia user
Date: Thu, 30 Apr 2026 00:33:14 +0000
Message-ID: <514097.rc3164979784@nixpkgs.nixlore.dev>
In-Reply-To: <514097.patch.1df2a4c72930@nixpkgs.nixlore.dev>
References: <514097@nixpkgs.nixlore.dev> <514097.patch.1df2a4c72930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514097#discussion_r3164979784
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/authelia.nix b/nixos/modules/services/security/authelia.nix
> @@ -373,21 +369,27 @@ in
> [...]
> +          # Mapping between the secret keys defined in the module and the Authelia env variables
> +          secretsEnvMap = {
> +            "jwtSecretFile" = "AUTHELIA_IDENTITY_VALIDATION_RESET_PASSWORD_JWT_SECRET_FILE";
> +            "storageEncryptionKeyFile" = "AUTHELIA_STORAGE_ENCRYPTION_KEY_FILE";
> +            "sessionSecretFile" = "AUTHELIA_SESSION_SECRET_FILE";
> +            "oidcHmacSecretFile" = "AUTHELIA_IDENTITY_PROVIDERS_OIDC_HMAC_SECRET_FILE";
> +          };
> +          nonNullSecretsEnvMap = lib.filterAttrs (k: _: instance.secrets.${k} != null) secretsEnvMap;

It would be cleaner to switch the order like this. Also, small nit, but the keys don't need to be quoted.
```suggestion
          envSecretsMap = {
            AUTHELIA_IDENTITY_VALIDATION_RESET_PASSWORD_JWT_SECRET_FILE = "jwtSecretFile";
            AUTHELIA_STORAGE_ENCRYPTION_KEY_FILE = "storageEncryptionKeyFile";
            AUTHELIA_SESSION_SECRET_FILE = "sessionSecretFile";
            AUTHELIA_IDENTITY_PROVIDERS_OIDC_HMAC_SECRET_FILE = "oidcHmacSecretFile";
          };
          nonNullEnvSecretsMap = lib.filterAttrs (_: v: instance.secrets.${v} != null) envSecretsMap;
```
