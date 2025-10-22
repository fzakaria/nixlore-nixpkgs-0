From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wanderer: init at 0.21.0, nixos/wanderer: init
Date: Wed, 22 Oct 2025 01:50:16 +0000
Message-ID: <445238.rc2450170496@nixpkgs.nixlore.dev>
In-Reply-To: <445238.patch.a806564331be@nixpkgs.nixlore.dev>
References: <445238@nixpkgs.nixlore.dev> <445238.patch.a806564331be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445238#discussion_r2450170496
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wanderer.nix b/nixos/modules/services/web-apps/wanderer.nix
> @@ -0,0 +1,300 @@
> [...]
> +        group = cfg.group;
> +        isSystemUser = true;
> +      };
> +    };
> +
> +    users.groups = lib.mkIf (cfg.group == "wanderer") {
> +      wanderer = { };
> +    };

Could you check whether the service plays well with `DynamicUser`?

```suggestion
      extraConfig = mkOption {
        type =
          with types;
          attrsOf (
            nullOr (oneOf [
              bool
              int
              str
            ])
          );
        default = { };
        example = literalExpression ''
          {
            POCKETBASE_SMTP_SENDER_NAME = "MyWandererInstance";
          }
        '';
        description = ''
          The configuration of wanderer is handled through environment variables.
          The available configuration options can be found in [the wanderer docs](https://wanderer.to/run/environment-configuration/).
        '';
      };

      secretsFile = mkOption {
        type = types.path;
        example = "/run/secrets/wanderer";
        description = ''
          Secrets like {env}`MEILI_MASTER_KEY` and {env}`POCKETBASE_ENCRYPTION_KEY`
          must be passed to the service without adding them to the world-readable Nix store.

          This file needs to be available on the host on which `wanderer` is running.
          {env}`POCKETBASE_ENCRYPTION_KEYE` must be exactly 32 characters long.
          One way to generate such a secret is to use `openssl rand -hex 16`.

          At a **minimum**, the contents of the file must look like this:
          ```
          MEILI_MASTER_KEY=...master key used by the wanderer backend and frontend, and by meilisearch...
          POCKETBASE_ENCRYPTION_KEY=...encryption key used by the wanderer backend, exactly 32 chars long...
          ```
        '';
      };

      package = mkPackageOption pkgs "wanderer" { };
    };
  };

  config = mkIf cfg.enable {
    systemd.services.wanderer = {
      description = "wanderer pocketbase db";
      after = [
        "network.target"
        "meilisearch.service"
      ];
      wantedBy = [ "wanderer-web.service" ];

      serviceConfig = {
        Type = "simple";
        DynamicUser = true;
        User = "wanderer";
        Group = "wanderer";

        StateDirectory = baseNameOf stateDir;
        WorkingDirectory = stateDir;
        Environment = [
          "ORIGIN=${cfg.origin}"
          "MEILI_URL=${cfg.services.meilisearch.url}"

          "POCKETBASE_CRON_SYNC_SCHEDULE=\"${cfg.settings.syncSchedule}\""
        ]
        ++ attrValues (mapAttrs (name: value: name + "=" + builtins.toString value) cfg.extraConfig);
        EnvironmentFile = cfg.secretsFile;
        ExecStartPre =
          pkgs.writeShellScript "wanderer-start-pre" # bash
            ''
              mkdir -p ${stateDir}/migrations
              ln -sfn ${cfg.package}/share/initial_data ${stateDir}/migrations/initial_data
            '';
        ExecStart =
          let
            url = cfg.services.pocketbase.url;
            scheme =
              if lib.hasPrefix "https://" url then
                "https"
              else if lib.hasPrefix "http://" url then
                "http"
              else
                throw "pocketbase url must start with http:// or https://";
            host = lib.removePrefix "${scheme}://" url;
          in
          "${getExe cfg.package} serve --dir=\"${stateDir}\" --${scheme}=\"${host}\"";
        Restart = "on-failure";
      };
    };

    systemd.services.wanderer-web = {
      description = "wanderer web app";
      after = [
        "wanderer.service"
        "meilisearch.service"
      ];
      wantedBy = [ "multi-user.target" ];

      path = [ pkgs.unionfs-fuse ];

      serviceConfig = {
        Type = "simple";
        DynamicUser = true;
        User = "wanderer";
        Group = "wanderer";

        StateDirectory = baseNameOf stateDir;
        WorkingDirectory = "${cfg.package}/share/web";
        Environment = [
          "ORIGIN=${cfg.origin}"
          "PORT=${toString cfg.port}"
          "MEILI_URL=${cfg.services.meilisearch.url}"

          "BODY_SIZE_LIMIT=${cfg.settings.bodySizeLimit}"
          "UPLOAD_FOLDER=${cfg.settings.uploadDir}"
          "PUBLIC_DISABLE_SIGNUP=${boolToString cfg.settings.disableSignup}"
          "PUBLIC_PRIVATE_INSTANCE=${boolToString cfg.settings.privateInstance}"

          "PUBLIC_POCKETBASE_URL=${cfg.services.pocketbase.url}"
          "PUBLIC_VALHALLA_URL=${cfg.services.valhalla.url}"
          "PUBLIC_NOMINATIM_URL=${cfg.services.nominatim.url}"
        ]
        ++ attrValues (mapAttrs (name: value: name + "=" + builtins.toString value) cfg.extraConfig);
        EnvironmentFile = cfg.secretsFile;
        ExecStartPre =
          pkgs.writeShellScript "wanderer-web-start-pre" # bash
            ''
              ln -sfn ${cfg.package}/share/web ${stateDir}/web
            '';
        ExecStart = "${pkgs.nodejs}/bin/node ${stateDir}/web/build/index.js";
        Restart = "on-failure";
      };
    };

    services.meilisearch = mkIf cfg.services.meilisearch.enable {
      enable = true;
    };
    systemd.services.meilisearch = mkIf cfg.services.meilisearch.enable {
      wantedBy = [
        "wanderer.service"
        "wanderer-web.service"
      ];
      serviceConfig = {
        Environment = [ "MEILI_URL=${cfg.services.meilisearch.url}" ];
        EnvironmentFile = cfg.secretsFile;
      };
    };
```
