From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pretalx: Add support for secrets
Date: Wed, 04 Feb 2026 14:34:32 +0000
Message-ID: <486936.patch.188bcbd94981@nixpkgs.nixlore.dev>
In-Reply-To: <486936@nixpkgs.nixlore.dev>
References: <486936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486936/commits/188bcbd94981706d94883939a4b0ffae4c506db4
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty much all settings can be set by env variables
---
 nixos/modules/services/web-apps/pretalx.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/modules/services/web-apps/pretalx.nix b/nixos/modules/services/web-apps/pretalx.nix
index f1f56ffb0d51..37527a4e1688 100644
--- a/nixos/modules/services/web-apps/pretalx.nix
+++ b/nixos/modules/services/web-apps/pretalx.nix
@@ -53,6 +53,17 @@ in
       '';
     };
 
+    environmentFiles = lib.mkOption {
+      description = ''
+        Environment files that allow passing secret configuration values.
+
+        Each line must follow the `PRETALX_SECTION_KEY=value` pattern.
+      '';
+      type = lib.types.listOf lib.types.path;
+      default = [ ];
+      example = [ "/run/secrets/pretalx/env" ];
+    };
+
     group = lib.mkOption {
       type = lib.types.str;
       default = "pretalx";
@@ -320,6 +331,9 @@ in
         if [[ "$USER" != ${cfg.user} ]]; then
           sudo='exec /run/wrappers/bin/sudo -u ${cfg.user} --preserve-env=PRETALX_CONFIG_FILE'
         fi
+        set -a
+        ${lib.concatMapStringsSep "\n" (file: ". ${lib.escapeShellArg file}") cfg.environmentFiles}
+        set +a
         export PRETALX_CONFIG_FILE=${configFile}
         $sudo ${lib.getExe' pythonEnv "pretalx-manage"} "$@"
       '')
@@ -393,6 +407,7 @@ in
           serviceConfig = {
             User = "pretalx";
             Group = "pretalx";
+            EnvironmentFile = cfg.environmentFiles;
             StateDirectory = [
               "pretalx"
               "pretalx/media"
