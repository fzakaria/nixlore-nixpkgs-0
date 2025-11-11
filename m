From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/n8n: handle _FILE env variables with systemd's LoadCredential
Date: Tue, 11 Nov 2025 16:18:41 +0000
Message-ID: <460626.rc2514846628@nixpkgs.nixlore.dev>
In-Reply-To: <460626.patch.6ef54c585b8a@nixpkgs.nixlore.dev>
References: <460626@nixpkgs.nixlore.dev> <460626.patch.6ef54c585b8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460626#discussion_r2514846628
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
> @@ -30,6 +42,17 @@ in
> [...]
> +        Simply point them to your secret file paths (e.g., from agenix or sops-nix).
> +      '';
> +      example = lib.literalExpression ''
> +        {
> +          N8N_ENCRYPTION_KEY_FILE = config.age.secrets.n8nEncryptionKey.path;
> +          DB_POSTGRESDB_PASSWORD_FILE = config.age.secrets.dbPassword.path;
> +          WEBHOOK_URL = "https://n8n.example.com";
> +        }

While I appreciate concrete real world examples (which are often lacking in nixpkgs), I don't think we should mention secret management tools and just say it requires a file path, and optionally that it can be set with agenix or sops-nix. Users of those tools should know how to use it.

```suggestion
        Environment variables ending with `_FILE` are automatically handled as secrets:
        they are loaded via systemd credentials for secure access with `DynamicUser=true`.
        
        This can be useful to pass secrets via tools like `agenix` or `sops-nix`.
      '';
      example = {
          N8N_ENCRYPTION_KEY_FILE = "/run/n8n/encryption_key";
          DB_POSTGRESDB_PASSWORD_FILE = "/run/n8n/db_postgresdb_password";
          WEBHOOK_URL = "https://n8n.example.com";
      }
```
