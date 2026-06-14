From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pgdog: init module
Date: Sun, 14 Jun 2026 22:59:58 +0000
Message-ID: <528005.rc3410396990@nixpkgs.nixlore.dev>
In-Reply-To: <528005.patch.92ee22ef8b96@nixpkgs.nixlore.dev>
References: <528005@nixpkgs.nixlore.dev> <528005.patch.92ee22ef8b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528005#discussion_r3410396990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/pgdog.nix b/nixos/modules/services/databases/pgdog.nix
> @@ -0,0 +1,225 @@
> [...]
> +    warnings =
> +      [ ]
> +      ++ (lib.optional (
> +        cfg.settingsFile != null && cfg.settingsFile != "" && cfg.settings != { }
> +      ) "services.pgdog.settings will be ignored since services.pgdog.settingsFile has been set.")
> +      ++ (lib.optional (
> +        cfg.usersFile != null && cfg.usersFile != "" && cfg.users != { }
> +      ) "services.pgdog.users will be ignored since services.pgdog.usersFile has been set.");

```suggestion
    warnings = lib.optional (
        cfg.settingsFile != null && cfg.settingsFile != "" && cfg.settings != { }
      ) "services.pgdog.settings will be ignored since services.pgdog.settingsFile has been set."
      ++ lib.optional (
        cfg.usersFile != null && cfg.usersFile != "" && cfg.users != { }
      ) "services.pgdog.users will be ignored since services.pgdog.usersFile has been set.";
```

Should we not make this an assertion as this is clearly an error?
