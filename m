From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Mon, 23 Mar 2026 22:54:41 +0000
Message-ID: <446307.c4114228586@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4114228586
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We solved that problem thanks to the activation script, remember ? 😊

Do you mean that you want this script back?
```nix
 cleanConfigDirs = ''
        if [ -d ${config_paths.config_dir}/patterns ]; then
          rm -rf ${config_paths.config_dir}/patterns
        fi
      '';

      createConfigDirs = lib.concatMapStringsSep "\n" installDir [
        config_paths.config_dir
        cfg.settings.config.crowdsec_service.acquisition_dir
        config_paths.notification_dir
        "${config_paths.config_dir}/appsec-configs"
        "${config_paths.config_dir}/appsec-rules"
        "${config_paths.config_dir}/collections"
        "${config_paths.config_dir}/console"
        "${config_paths.config_dir}/contexts"
        "${config_paths.config_dir}/hub"
        "${config_paths.config_dir}/parsers"
        "${config_paths.config_dir}/parsers/s00-raw"
        "${config_paths.config_dir}/parsers/s01-parse"
        "${config_paths.config_dir}/parsers/s02-enrich"
        "${config_paths.config_dir}/postoverflows"
        "${config_paths.config_dir}/postoverflows/s00-enrich"
        "${config_paths.config_dir}/postoverflows/s01-whitelist"
        "${config_paths.config_dir}/scenarios"
      ];

      setupConfigDirs = ''
        ${cleanConfigDirs}
        ${createConfigDirs}

      '';
```
in this case, it wouldn't have fixed that :D since the activation script only creates and removes directories (but on the other hand I'm sorry for getting those bugs.... ._.)

**EDIT:**
But maybe understand my motivation for the change from `environment.etc` to `systemd.tmpfiles.settings`:
The `profiles.yaml` (and some other files) were used to be created by `environment.etc`. So this assumed that the user doesn't change any of the `config_paths` (or any other file which should be usually created in `/etc/crowdsec`) but the user _can_ change those paths to their hearts content. That's why I chose to move all `environment.etc` files to `systemd.tmpfiles.settings` to make the config (hopefully) still functional while using a ~~bogus~~ different path for some files.
