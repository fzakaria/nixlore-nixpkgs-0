From: "Tobias M" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/immich: add immich-admin wrapper
Date: Tue, 14 Oct 2025 13:13:46 +0000
Message-ID: <451949.patch.5ff5041111ed@nixpkgs.nixlore.dev>
In-Reply-To: <451949@nixpkgs.nixlore.dev>
References: <451949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451949/commits/5ff5041111ed7d6efa158beb3ae53fa50bf1d96e
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The immich-admin tool shipped with the Immich package is currently
unusable for Immich as configured by the NixOS module since it needs to
have the correct execution environment (especially environment
variables) set up. Therefore, add a wrapper that is optionally added to
the system path that allows actually running immich-admin commands.

Disclaimer: I've only tested reset-admin-password personally. Other
commands might need further additions to match the service environment.
---
 nixos/modules/services/web-apps/immich.nix | 37 ++++++++++++++++++++++
 nixos/tests/web-apps/immich.nix            |  6 ++++
 2 files changed, 43 insertions(+)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index 328788c6acd1..04eb6bfc0f5a 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -14,6 +14,35 @@ let
     loadCredential = true;
   } cfg.settings "/run/immich/config.json";
 
+  adminWrapper = pkgs.writeShellApplication {
+    name = "immich-admin";
+
+    text = ''
+      echo "This is a wrapper provided by NixOS that tries to mimic the execution environment of Immich itself."
+      echo "However, not all aspects are replicated fully at the moment, so some commands might fail, especially new additions."
+      echo "Therefore, please report issues with this wrapper in the Nixpkgs issue tracker: github.com/NixOS/nixpkgs/issues"
+      echo
+
+      exec ${lib.getExe' config.systemd.package "systemd-run"} \
+        --collect \
+        --pty \
+        --service-type=exec \
+        --quiet \
+        ${lib.optionalString (cfg.secretsFile != null) "-p EnvironmentFile=${cfg.secretsFile}"} \
+        ${lib.concatMapAttrsStringSep " " (n: v: "-E ${n}=${v}") config.services.immich.environment} \
+        -p User="${cfg.user}" \
+        -p Group="${cfg.group}" \
+        ${
+          lib.optionalString (
+            cfg.redis.enable && isRedisUnixSocket
+          ) "-p SupplementaryGroups=${config.services.redis.servers.immich.group}"
+        } \
+        -- \
+        ${lib.getExe' config.services.immich.package "immich-admin"} \
+        "$@"
+    '';
+  };
+
   commonServiceConfig = {
     Type = "simple";
     Restart = "on-failure";
@@ -99,6 +128,12 @@ in
     enable = mkEnableOption "Immich";
     package = lib.mkPackageOption pkgs "immich" { };
 
+    enableAdminWrapper =
+      mkEnableOption "the immich-admin wrapper that mimics the execution environment of the systemd service"
+      // {
+        default = true;
+      };
+
     mediaLocation = mkOption {
       type = types.path;
       default = "/var/lib/immich";
@@ -444,6 +479,8 @@ in
       };
     };
 
+    environment.systemPackages = lib.optional cfg.enableAdminWrapper adminWrapper;
+
     systemd.tmpfiles.settings = {
       immich = {
         # Redundant to the `UMask` service config setting on new installs, but installs made in
diff --git a/nixos/tests/web-apps/immich.nix b/nixos/tests/web-apps/immich.nix
index ed45621924da..fb3b9cba7889 100644
--- a/nixos/tests/web-apps/immich.nix
+++ b/nixos/tests/web-apps/immich.nix
@@ -82,5 +82,11 @@
     """ % token)
     assert sum(json.loads(res)["backupDatabase"]["jobCounts"].values()) >= 1
     machine.wait_until_succeeds("ls /var/lib/immich/backups/*.sql.gz")
+
+    with subtest("Test immich-admin"):
+      machine.succeed("echo admin2 | immich-admin reset-admin-password")
+      machine.succeed("""
+        curl -f --json '{ "email": "test@example.com", "password": "admin2" }' http://localhost:2283/api/auth/login
+      """)
   '';
 }
