From: "ElXreno" <ElXreno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Mon, 29 Jun 2026 10:54:22 +0000
Message-ID: <535319.rc3491141468@nixpkgs.nixlore.dev>
In-Reply-To: <535319.patch.54382a56eac8@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.patch.54382a56eac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r3491141468
X-GitHub-Login: ElXreno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec/default.nix b/nixos/modules/services/security/crowdsec/default.nix
> @@ -496,489 +656,315 @@ in
> [...]
> +        config_paths.config_dir
> +        config_paths.data_dir
> +        config_paths.hub_dir
> +        config_paths.notification_dir
> +        config_paths.plugin_dir
> +        cfg.settings.config.crowdsec_service.acquisition_dir
> +        "${config_paths.config_dir}/console"
> +        "${config_paths.config_dir}/scenarios"

```diff
diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
index f0d3dfb33e76f..2ed4dbec0aaf1 100644
--- a/nixos/modules/services/security/crowdsec.nix
+++ b/nixos/modules/services/security/crowdsec.nix
@@ -665,6 +665,17 @@ in
         cfg.settings.config.crowdsec_service.acquisition_dir
         "${config_paths.config_dir}/console"
         "${config_paths.config_dir}/scenarios"
+        "${config_paths.config_dir}/parsers/s00-raw"
+        "${config_paths.config_dir}/parsers/s01-parse"
+        "${config_paths.config_dir}/parsers/s02-enrich"
+        "${config_paths.config_dir}/postoverflows/s00-enrich"
+        "${config_paths.config_dir}/postoverflows/s01-whitelist"
+        "${config_paths.config_dir}/contexts"
       ];
 
       setupScript = pkgs.writeShellApplication {
```
