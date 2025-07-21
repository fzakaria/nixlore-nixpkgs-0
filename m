From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Mon, 21 Jul 2025 04:17:04 +0000
Message-ID: <426875.rc2218150806@nixpkgs.nixlore.dev>
In-Reply-To: <426875.r3036398967@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev> <426875.r3036398967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#discussion_r2218150806
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,924 @@
> [...]
> +          notification_dir = notificationsDir;
> +          plugin_dir = pluginDir;
> +          pattern_dir = patternsDir;
> +        };
> +        db_config = {
> +          type = mkDefault "sqlite";
> +          db_path = mkDefault (lib.strings.normalizePath "${stateDir}/crowdsec.db");
> +          use_wal = mkDefault true;

```suggestion
          type = lib.mkDefault "sqlite";
          db_path = lib.mkDefault (lib.strings.normalizePath "${stateDir}/crowdsec.db");
          use_wal = lib.mkDefault true;
```
