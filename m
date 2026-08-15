From: "Lyle Mantooth" <lyle@menteeth.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tandoor-recipes: add secretKeyFile option
Date: Sat, 15 Aug 2026 17:39:19 +0000
Message-ID: <553045.patch.2d6f9970a396@nixpkgs.nixlore.dev>
In-Reply-To: <553045@nixpkgs.nixlore.dev>
References: <553045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553045/commits/2d6f9970a396a1fb15c44b835365bc070be820cc
X-GitHub-Login: IslandUsurper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows the Django secret key to be passed securely as a systemd
credential instead of set in plain-text in the Nix store in the process
Environment.
---
 .../manual/release-notes/rl-2611.section.md   |  2 ++
 .../modules/services/misc/tandoor-recipes.nix | 19 ++++++++++++++++++-
 2 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index fafd7c8af491..16dc0c420d64 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -207,6 +207,8 @@
     and the default changed to a UNIX domain socket.
   - A cookie-cutter nginx vhost can be enabled at [](#opt-services.netbox.nginx.enable).
 
+- [services.tandoor-recipes](#opt-services.tandoor-recipes.enable) now has a [secretKeyFile](#opt-services.tandoor-recipes.secretKeyFile) option.
+
 - The [monero](#opt-services.monero.enable) systemd service has been security hardened.
 
 - `security.run0.enableSudoAlias` now uses the `run0-sudo-shim` instead of a shell-script to improve compatibility.
diff --git a/nixos/modules/services/misc/tandoor-recipes.nix b/nixos/modules/services/misc/tandoor-recipes.nix
index af9c23cb254b..05d9574b7ed5 100644
--- a/nixos/modules/services/misc/tandoor-recipes.nix
+++ b/nixos/modules/services/misc/tandoor-recipes.nix
@@ -26,12 +26,22 @@ let
   manage = pkgs.writeShellScript "manage" ''
     set -o allexport # Export the following env vars
     ${lib.toShellVars env}
+    if [ -f "${cfg.secretKeyFile}" ]; then
+      SECRET_KEY=$(cat "${cfg.secretKeyFile}")
+    fi
     # UID is a read-only shell variable
     eval "$(${config.systemd.package}/bin/systemctl show -pUID,GID,MainPID tandoor-recipes.service | tr '[:upper:]' '[:lower:]')"
     exec ${pkgs.util-linux}/bin/nsenter \
       -t $mainpid -m -S $uid -G $gid --wdns=${stateDir} \
       ${pkg}/bin/tandoor-recipes "$@"
   '';
+
+  start = pkgs.writeShellScript "start" ''
+    if [ -z "''${CREDENTIALS_DIRECTORY}/tandoor_secret_key" ]; then
+      export SECRET_KEY=$(cat "''${CREDENTIALS_DIRECTORY}/tandoor_secret_key")
+    fi
+    ${pkg.python.pkgs.gunicorn}/bin/gunicorn recipes.wsgi
+  '';
 in
 {
   meta = {
@@ -81,6 +91,12 @@ in
       };
     };
 
+    secretKeyFile = lib.mkOption {
+      type = lib.types.path;
+      description = "Path to file containing the secret key.";
+      example = "config.age.secrets.tandoor-secret-key.path";
+    };
+
     user = lib.mkOption {
       type = lib.types.str;
       default = "tandoor_recipes";
@@ -130,7 +146,7 @@ in
 
       serviceConfig = {
         ExecStart = ''
-          ${pkg.python.pkgs.gunicorn}/bin/gunicorn recipes.wsgi
+          ${start}
         '';
         Restart = "on-failure";
 
@@ -142,6 +158,7 @@ in
         ++ lib.optional (env.MEDIA_ROOT == "/var/lib/tandoor-recipes/media") "tandoor-recipes/media";
         WorkingDirectory = stateDir;
         RuntimeDirectory = "tandoor-recipes";
+        LoadCredential = "tandoor_secret_key:${cfg.secretKeyFile}";
 
         BindReadOnlyPaths = [
           "${config.security.pki.caBundle}:/etc/ssl/certs/ca-certificates.crt"
