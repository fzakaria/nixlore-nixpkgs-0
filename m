From: "bct" <bct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: use systemd's LoadCredential for secrets
Date: Fri, 02 Jan 2026 18:37:37 +0000
Message-ID: <474559.rc2658219045@nixpkgs.nixlore.dev>
In-Reply-To: <474559.patch.6194718fbf6b@nixpkgs.nixlore.dev>
References: <474559@nixpkgs.nixlore.dev> <474559.patch.6194718fbf6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474559#discussion_r2658219045
X-GitHub-Login: bct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
> @@ -8,6 +8,34 @@
> [...]
> +  # Partition environment variables into regular and file-based (_FILE suffix)
> +  regularEnv = lib.filterAttrs (name: _value: !(lib.hasSuffix "_FILE" name)) cfg.environment;
> +  fileBasedEnv = lib.filterAttrs (name: _value: lib.hasSuffix "_FILE" name) cfg.environment;
> +
> +  # Transform file-based env vars to point to credentials directory
> +  fileBasedEnvTransformed = lib.mapAttrs' (
> +    varName: _secretPath: lib.nameValuePair varName "%d/${envVarToCredName varName}"
> +  ) fileBasedEnv;

```suggestion
  fileBasedEnvTransformed = lib.mapAttrs (
    varName: _secretPath: "%d/${envVarToCredName varName}"
  ) fileBasedEnv;
```
