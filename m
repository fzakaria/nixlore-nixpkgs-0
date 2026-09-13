From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Sun, 13 Sep 2026 22:02:55 +0000
Message-ID: <552103.rc4001045378@nixpkgs.nixlore.dev>
In-Reply-To: <552103.rc4000901064@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.rc4000901064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4001045378
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/default.nix b/nixos/modules/services/mail/stalwart/default.nix
> @@ -0,0 +1,414 @@
> [...]
> +            let
> +              cmd = lib.strings.join " " (
> +                (lib.optionals since0_16 [
> +                  "STALWART_RECOVERY_MODE=${toString cfg.recovery.enable}"
> +                  "STALWART_RECOVERY_MODE_PORT=${toString cfg.recovery.port}"
> +                  "STALWART_RECOVERY_ADMIN=${lib.escapeShellArg cfg.admin.username}:`cat ${lib.escapeShellArg cfg.admin.passwordFile}`"
> +                  "STALWART_PUBLIC_URL=${cfg.url}"
> +                ])

By now, I'd rather replace the suggestion above with this change, which:
- uses `Environment=` instead of a brittle `bash -c "…"` construct
- evaluates `cfg.admin.username` and `cfg.admin.passwordFile` only, when `cfg.admin.enable` is true
- evaluates `cfg.recovery.port` only when `cfg.recovery.enable` is true

```diff
diff --git a/systems/mailserver/stalwart.nix b/systems/mailserver/stalwart.nix
index 699617ed81..62fc23332b 100644
--- a/systems/mailserver/stalwart.nix
+++ b/systems/mailserver/stalwart.nix
@@ -321,22 +321,17 @@
               ''
                 ${lib.getExe' pkgs.coreutils "mkdir"} -p ${cfg.dataDir}/db
               '';
-          ExecStart =
-            let
-              cmd = lib.strings.join " " (
-                (lib.optionals since0_16 [
-                  "STALWART_RECOVERY_MODE=${toString cfg.recovery.enable}"
-                  "STALWART_RECOVERY_MODE_PORT=${toString cfg.recovery.port}"
-                  "STALWART_RECOVERY_ADMIN=${lib.escapeShellArg cfg.admin.username}:`cat ${lib.escapeShellArg cfg.admin.passwordFile}`"
-                  "STALWART_PUBLIC_URL=${cfg.url}"
-                ])
-                ++ [
-                  (lib.getExe cfg.package)
-                  "--config=${configFile}"
-                ]
-              );
-            in
-            "${lib.getExe pkgs.bash} -c ${lib.escapeShellArg cmd}";
+          ExecStart = "${lib.getExe cfg.package} --config=${configFile}";
+          Environment = lib.optionals since0_16 [
+              "STALWART_PUBLIC_URL=${cfg.url}"
+            ]
+            ++ lib.optionals cfg.admin.enable [
+              "STALWART_RECOVERY_ADMIN=${lib.escapeShellArg cfg.admin.username}:`cat ${lib.escapeShellArg cfg.admin.passwordFile}`"
+            ]
+            ++ lib.optionals cfg.recovery.enable [
+              "STALWART_RECOVERY_MODE_PORT=${toString cfg.recovery.port}"
+              "STALWART_RECOVERY_MODE=${toString cfg.recovery.enable}"
+          ];
           EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
           LoadCredential = lib.mapAttrsToList (key: value: "${key}:${value}") cfg.credentials;
```
