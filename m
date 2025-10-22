From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wanderer: init at 0.21.0, nixos/wanderer: init
Date: Wed, 22 Oct 2025 01:17:20 +0000
Message-ID: <445238.rc2450120358@nixpkgs.nixlore.dev>
In-Reply-To: <445238.patch.a806564331be@nixpkgs.nixlore.dev>
References: <445238@nixpkgs.nixlore.dev> <445238.patch.a806564331be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445238#discussion_r2450120358
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wanderer.nix b/nixos/modules/services/web-apps/wanderer.nix
> @@ -0,0 +1,300 @@
> [...]
> +        ++ attrValues (mapAttrs (name: value: name + "=" + builtins.toString value) cfg.extraConfig);
> +        EnvironmentFile = cfg.secretsFile;
> +        ExecStartPre =
> +          pkgs.writeShellScript "wanderer-start-pre" # bash
> +            ''
> +              mkdir -p ${stateDir}/migrations
> +              ln -sfn ${cfg.package}/share/initial_data ${stateDir}/migrations/initial_data
> +            '';

The symlink is better done through bindmounts and without a bash wrapper

```suggestion
        StateDirectory = [
          (baseNameOf stateDir)
          "${baseNameOf stateDir}/migrations"
        ];
        BindReadOnlyPaths = [
          "${cfg.package}/share/initial_data:${stateDir}/migrations"
        ];
        WorkingDirectory = stateDir;
        Environment = [
          "ORIGIN=${cfg.origin}"
          "MEILI_URL=${cfg.services.meilisearch.url}"

          "POCKETBASE_CRON_SYNC_SCHEDULE=\"${cfg.settings.syncSchedule}\""
        ]
        ++ attrValues (mapAttrs (name: value: name + "=" + builtins.toString value) cfg.extraConfig);
        EnvironmentFile = cfg.secretsFile;
```
