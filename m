From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wanderer: init at 0.21.0, nixos/wanderer: init
Date: Wed, 22 Oct 2025 01:31:42 +0000
Message-ID: <445238.rc2450143757@nixpkgs.nixlore.dev>
In-Reply-To: <445238.patch.a806564331be@nixpkgs.nixlore.dev>
References: <445238@nixpkgs.nixlore.dev> <445238.patch.a806564331be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445238#discussion_r2450143757
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wanderer.nix b/nixos/modules/services/web-apps/wanderer.nix
> @@ -0,0 +1,300 @@
> [...]
> +        ]
> +        ++ attrValues (mapAttrs (name: value: name + "=" + builtins.toString value) cfg.extraConfig);
> +        EnvironmentFile = cfg.secretsFile;
> +        ExecStartPre =
> +          pkgs.writeShellScript "wanderer-web-start-pre" # bash
> +            ''
> +              ln -sfn ${cfg.package}/share/web ${stateDir}/web
> +            '';

```suggestion
      
      environment = {
        ORIGIN = cfg.origin;
        PORT = toString cfg.port;
        MEILI_URL = cfg.services.meilisearch.url;

        BODY_SIZE_LIMIT = cfg.settings.bodySizeLimit;
        UPLOAD_FOLDER = cfg.settings.uploadDir;
        PUBLIC_DISABLE_SIGNUP = boolToString cfg.settings.disableSignup;
        PUBLIC_PRIVATE_INSTANCE = boolToString cfg.settings.privateInstance;

        PUBLIC_POCKETBASE_URL = cfg.services.pocketbase.url;
        PUBLIC_VALHALLA_URL = cfg.services.valhalla.url;
        PUBLIC_NOMINATIM_URL = cfg.services.nominatim.url;
      } // // (mapAttrs (_: toString) cfg.extraConfig);

      serviceConfig = {
        Type = "simple";
        User = cfg.user;
        Group = cfg.group;

        StateDirectory = [
          (baseNameOf stateDir)
          "${baseNameOf stateDir}/web"
        ];
        BindReadOnlyPaths = [
          "${cfg.package}/share/web:${stateDir}/web"
        ];
        
        WorkingDirectory = "${stateDir}/web/web";
        EnvironmentFile = cfg.secretsFile;
```
