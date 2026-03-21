From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-wide: make sudo wrappers compatible with nspawn containers
Date: Sat, 21 Mar 2026 13:50:08 +0000
Message-ID: <501951.patch.710e212f52e0@nixpkgs.nixlore.dev>
In-Reply-To: <501951@nixpkgs.nixlore.dev>
References: <501951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501951/commits/710e212f52e029aead44ed8ed79691ac89d88e10
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: cinereal <cinereal@riseup.net>
---
 nixos/modules/services/mail/mailman.nix            |  4 +++-
 nixos/modules/services/misc/omnom.nix              |  4 +++-
 nixos/modules/services/misc/paperless.nix          |  4 +++-
 nixos/modules/services/monitoring/librenms.nix     | 10 +++++++---
 nixos/modules/services/networking/pihole-ftl.nix   |  4 +++-
 nixos/modules/services/security/crowdsec.nix       |  4 +++-
 nixos/modules/services/web-apps/gancio.nix         |  4 +++-
 nixos/modules/services/web-apps/healthchecks.nix   |  4 +++-
 nixos/modules/services/web-apps/libretranslate.nix |  4 +++-
 nixos/modules/services/web-apps/mastodon.nix       |  4 +++-
 nixos/modules/services/web-apps/mediagoblin.nix    |  4 +++-
 nixos/modules/services/web-apps/pdfding.nix        |  4 +++-
 nixos/modules/services/web-apps/pixelfed.nix       |  4 +++-
 nixos/modules/services/web-apps/pretalx.nix        |  4 +++-
 nixos/modules/services/web-apps/pretix.nix         |  4 +++-
 nixos/modules/services/web-apps/snipe-it.nix       |  4 +++-
 16 files changed, 52 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
index ca30c830c58b..2fd7b4af9e49 100644
--- a/nixos/modules/services/mail/mailman.nix
+++ b/nixos/modules/services/mail/mailman.nix
@@ -547,7 +547,9 @@ in
           mv $out/bin/mailman $out/bin/.mailman-wrapped
           echo '#!${pkgs.runtimeShell}
           sudo=exec
-          if [[ "$USER" != mailman ]]; then
+          if [[ "''${USER:-root}" == 'root' ]]; then
+            sudo='exec runuser -u mailman --'
+          elif [[ "$USER" != "mailman" ]]; then
             sudo="exec /run/wrappers/bin/sudo -u mailman"
           fi
           $sudo ${placeholder "out"}/bin/.mailman-wrapped "$@"
diff --git a/nixos/modules/services/misc/omnom.nix b/nixos/modules/services/misc/omnom.nix
index 48d7a326d3ac..41182c38c11d 100644
--- a/nixos/modules/services/misc/omnom.nix
+++ b/nixos/modules/services/misc/omnom.nix
@@ -259,7 +259,9 @@ in
           #! ${pkgs.runtimeShell}
           cd ${cfg.dataDir}
           sudo=exec
-          if [[ "$USER" != ${cfg.user} ]]; then
+          if [[ "''${USER:-root}" == 'root' ]]; then
+            sudo='exec runuser -u ${cfg.user} --'
+          elif [[ "$USER" != "${cfg.user}" ]]; then
             sudo='exec /run/wrappers/bin/sudo -u ${cfg.user}'
           fi
           $sudo ${lib.getExe cfg.package} "$@"
diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index 9df4e99ff9a5..d11dd6adfb39 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -54,7 +54,9 @@ let
 
     cd '${cfg.dataDir}'
     sudo=exec
-    if [[ "$USER" != ${cfg.user} ]]; then
+    if [[ "''${USER:-root}" == 'root' ]]; then
+      sudo='exec runuser -u ${cfg.user} --'
+    elif [[ "$USER" != "${cfg.user}" ]]; then
       ${
         if config.security.sudo.enable then
           "sudo='exec ${config.security.wrapperDir}/sudo -u ${cfg.user} -E'"
diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
index 497cd38a4b09..d6074fda5842 100644
--- a/nixos/modules/services/monitoring/librenms.nix
+++ b/nixos/modules/services/monitoring/librenms.nix
@@ -41,7 +41,9 @@ let
   artisanWrapper = pkgs.writeShellScriptBin "librenms-artisan" ''
     cd ${package}
     sudo=exec
-    if [[ "$USER" != ${cfg.user} ]]; then
+    if [[ "''${USER:-root}" == 'root' ]]; then
+      sudo='exec runuser -u ${cfg.user} --'
+    elif [[ "$USER" != "${cfg.user}" ]]; then
       sudo='exec /run/wrappers/bin/sudo -u ${cfg.user}'
     fi
     $sudo ${package}/artisan "$@"
@@ -50,8 +52,10 @@ let
   lnmsWrapper = pkgs.writeShellScriptBin "lnms" ''
     cd ${package}
     sudo=exec
-    if [[ "$USER" != ${cfg.user} ]]; then
-    sudo='exec /run/wrappers/bin/sudo -u ${cfg.user}'
+    if [[ "''${USER:-root}" == 'root' ]]; then
+      sudo='exec runuser -u ${cfg.user} --'
+    elif [[ "$USER" != "${cfg.user}" ]]; then
+      sudo='exec /run/wrappers/bin/sudo -u ${cfg.user}'
     fi
     $sudo ${package}/lnms "$@"
   '';
diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
index 3840d6fefd12..9e28da3c776f 100644
--- a/nixos/modules/services/networking/pihole-ftl.nix
+++ b/nixos/modules/services/networking/pihole-ftl.nix
@@ -25,7 +25,9 @@ let
 
   piholeScript = pkgs.writeScriptBin "pihole" ''
     sudo=exec
-    if [[ "$USER" != '${cfg.user}' ]]; then
+    if [[ "''${USER:-root}" == 'root' ]]; then
+      sudo='exec runuser -u ${cfg.user} --'
+    elif [[ "$USER" != "${cfg.user}" ]]; then
       sudo='exec /run/wrappers/bin/sudo -u ${cfg.user}'
     fi
     $sudo ${getExe cfg.piholePackage} "$@"
diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
index 78d861604dad..ed9d3613486d 100644
--- a/nixos/modules/services/security/crowdsec.nix
+++ b/nixos/modules/services/security/crowdsec.nix
@@ -513,7 +513,9 @@ in
         # cscli needs crowdsec on it's path in order to be able to run `cscli explain`
         export PATH="$PATH:${lib.makeBinPath [ cfg.package ]}"
                 sudo=exec
-        if [ "$USER" != "${cfg.user}" ]; then
+        if [[ "''${USER:-root}" == 'root' ]]; then
+          sudo='exec runuser -u ${cfg.user} --'
+        elif [[ "$USER" != "${cfg.user}" ]]; then
           ${
             if config.security.sudo.enable then
               "sudo='exec ${config.security.wrapperDir}/sudo -u ${cfg.user}'"
diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
index 6dc6c26bc089..42879068fd39 100644
--- a/nixos/modules/services/web-apps/gancio.nix
+++ b/nixos/modules/services/web-apps/gancio.nix
@@ -171,7 +171,9 @@ in
         echo '#!${pkgs.runtimeShell}
         cd /var/lib/gancio/
         sudo=exec
-        if [[ "$USER" != ${cfg.user} ]]; then
+        if [[ "''${USER:-root}" == 'root' ]]; then
+          sudo='exec runuser -u ${cfg.user} --'
+        elif [[ "$USER" != "${cfg.user}" ]]; then
           sudo="exec /run/wrappers/bin/sudo -u ${cfg.user}"
         fi
         $sudo ${lib.getExe cfg.package} "''${@:--help}"
diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
index 80f10b4af6af..befb1e36111c 100644
--- a/nixos/modules/services/web-apps/healthchecks.nix
+++ b/nixos/modules/services/web-apps/healthchecks.nix
@@ -27,7 +27,9 @@ let
 
   healthchecksManageScript = pkgs.writeShellScriptBin "healthchecks-manage" ''
     sudo=exec
-    if [[ "$USER" != "${cfg.user}" ]]; then
+    if [[ "''${USER:-root}" == 'root' ]]; then
+      sudo='exec runuser -u ${cfg.user} --preserve-environment --'
+    elif [[ "$USER" != "${cfg.user}" ]]; then
       sudo='exec /run/wrappers/bin/sudo -u ${cfg.user} --preserve-env --preserve-env=PYTHONPATH'
     fi
     export $(cat ${environmentFile} | xargs)
diff --git a/nixos/modules/services/web-apps/libretranslate.nix b/nixos/modules/services/web-apps/libretranslate.nix
index b243f42e8100..90412a0a5bea 100644
--- a/nixos/modules/services/web-apps/libretranslate.nix
+++ b/nixos/modules/services/web-apps/libretranslate.nix
@@ -11,7 +11,9 @@ let
     set -a
     export HOME="/var/lib/libretranslate"
     sudo=exec
-    if [[ "$USER" != ${cfg.user} ]]; then
+    if [[ "''${USER:-root}" == 'root' ]]; then
+      sudo='exec runuser -u ${cfg.user} --preserve-environment --'
+    elif [[ "$USER" != "${cfg.user}" ]]; then
       sudo='exec /run/wrappers/bin/sudo -u ${cfg.user} --preserve-env'
     fi
     $sudo ${cfg.package}/bin/ltmanage keys --api-keys-db-path ${cfg.dataDir}/db/api_keys.db "$@"
diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 8021abb42ede..4d5aa66af065 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -150,7 +150,9 @@ let
       ${sourceExtraEnv}
 
       sudo=exec
-      if [[ "$USER" != ${cfg.user} ]]; then
+      if [[ "''${USER:-root}" == 'root' ]]; then
+        sudo='exec runuser -u ${cfg.user} --preserve-environment --'
+      elif [[ "$USER" != "${cfg.user}" ]]; then
         sudo='exec /run/wrappers/bin/sudo -u ${cfg.user} --preserve-env'
       fi
       $sudo ${cfg.package}/bin/tootctl "$@"
diff --git a/nixos/modules/services/web-apps/mediagoblin.nix b/nixos/modules/services/web-apps/mediagoblin.nix
index 081bfa763f9b..4c6f90f739c3 100644
--- a/nixos/modules/services/web-apps/mediagoblin.nix
+++ b/nixos/modules/services/web-apps/mediagoblin.nix
@@ -196,7 +196,9 @@ in
     environment.systemPackages = [
       (pkgs.writeShellScriptBin "mediagoblin-gmg" ''
         sudo=exec
-        if [[ "$USER" != mediagoblin ]]; then
+        if [[ "''${USER:-root}" == 'root' ]]; then
+          sudo='exec runuser -u mediagoblin --'
+        elif [[ "$USER" != "mediagoblin" ]]; then
          sudo='exec /run/wrappers/bin/sudo -u mediagoblin'
         fi
         $sudo sh -c "cd /var/lib/mediagoblin; env GI_TYPELIB_PATH=${GI_TYPELIB_PATH} GST_PLUGIN_PATH=${GST_PLUGIN_PATH} PATH=$PATH:${lib.makeBinPath path} ${lib.getExe' finalPackage "gmg"} $*"
diff --git a/nixos/modules/services/web-apps/pdfding.nix b/nixos/modules/services/web-apps/pdfding.nix
index cb5c5e729139..538a61d09fd8 100644
--- a/nixos/modules/services/web-apps/pdfding.nix
+++ b/nixos/modules/services/web-apps/pdfding.nix
@@ -302,7 +302,9 @@ in
             set +a
             ${loadCreds}
             sudo=exec
-            if [[ "$USER" != ${cfg.user} ]]; then
+            if [[ "''${USER:-root}" == 'root' ]]; then
+              sudo='exec runuser -u ${cfg.user} --preserve-environment --'
+            elif [[ "$USER" != "${cfg.user}" ]]; then
               sudo='${config.security.wrapperDir}/sudo -E -u ${cfg.user}'
             fi
             ${cmd}
diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
index 23a63607b8ec..1898c6e094a5 100644
--- a/nixos/modules/services/web-apps/pixelfed.nix
+++ b/nixos/modules/services/web-apps/pixelfed.nix
@@ -42,7 +42,9 @@ let
   pixelfed-manage = pkgs.writeShellScriptBin "pixelfed-manage" ''
     cd ${pixelfed}
     sudo=exec
-    if [[ "$USER" != ${user} ]]; then
+    if [[ "''${USER:-root}" == 'root' ]]; then
+      sudo='exec runuser -u ${cfg.user} --'
+    elif [[ "$USER" != "${cfg.user}" ]]; then
       sudo='exec /run/wrappers/bin/sudo -u ${user}'
     fi
     $sudo ${phpPackage}/bin/php artisan "$@"
diff --git a/nixos/modules/services/web-apps/pretalx.nix b/nixos/modules/services/web-apps/pretalx.nix
index 37527a4e1688..6673292c87c2 100644
--- a/nixos/modules/services/web-apps/pretalx.nix
+++ b/nixos/modules/services/web-apps/pretalx.nix
@@ -328,7 +328,9 @@ in
       (pkgs.writeScriptBin "pretalx-manage" ''
         cd ${cfg.settings.filesystem.data}
         sudo=exec
-        if [[ "$USER" != ${cfg.user} ]]; then
+        if [[ "''${USER:-root}" == 'root' ]]; then
+          sudo='exec runuser -u ${cfg.user} --preserve-environment --'
+        elif [[ "$USER" != "${cfg.user}" ]]; then
           sudo='exec /run/wrappers/bin/sudo -u ${cfg.user} --preserve-env=PRETALX_CONFIG_FILE'
         fi
         set -a
diff --git a/nixos/modules/services/web-apps/pretix.nix b/nixos/modules/services/web-apps/pretix.nix
index c62ae9bcc49e..eac3b97a76ac 100644
--- a/nixos/modules/services/web-apps/pretix.nix
+++ b/nixos/modules/services/web-apps/pretix.nix
@@ -399,7 +399,9 @@ in
       (pkgs.writeScriptBin "pretix-manage" ''
         cd ${cfg.settings.pretix.datadir}
         sudo=exec
-        if [[ "$USER" != ${cfg.user} ]]; then
+        if [[ "''${USER:-root}" == 'root' ]]; then
+          sudo='exec runuser -u ${cfg.user} --preserve-environment --'
+        elif [[ "$USER" != "${cfg.user}" ]]; then
           sudo='exec /run/wrappers/bin/sudo -u ${cfg.user} ${optionalString withRedis "-g redis-pretix"} --preserve-env=PRETIX_CONFIG_FILE'
         fi
         export PRETIX_CONFIG_FILE=${configFile}
diff --git a/nixos/modules/services/web-apps/snipe-it.nix b/nixos/modules/services/web-apps/snipe-it.nix
index 818aea70a039..aeef7d56df63 100644
--- a/nixos/modules/services/web-apps/snipe-it.nix
+++ b/nixos/modules/services/web-apps/snipe-it.nix
@@ -28,7 +28,9 @@ let
       #! ${pkgs.runtimeShell}
       cd "${snipe-it}/share/php/snipe-it"
       sudo=exec
-      if [[ "$USER" != ${user} ]]; then
+      if [[ "''${USER:-root}" == 'root' ]]; then
+        sudo='exec runuser -u ${cfg.user} --'
+      elif [[ "$USER" != "${cfg.user}" ]]; then
         sudo='exec /run/wrappers/bin/sudo -u ${user}'
       fi
       $sudo ${phpPackage}/bin/php artisan $*
