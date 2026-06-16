From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/liberaforms: init
Date: Tue, 16 Jun 2026 18:07:53 +0000
Message-ID: <532395.patch.748bff515817@nixpkgs.nixlore.dev>
In-Reply-To: <532395@nixpkgs.nixlore.dev>
References: <532395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532395/commits/748bff515817dfff89481cacdd10f3702ca7ea35
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/networking/liberaforms.nix       | 78 +++++++++++++++++++
 2 files changed, 79 insertions(+)
 create mode 100644 nixos/modules/services/networking/liberaforms.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 3467f312c430..57606771ee85 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1270,6 +1270,7 @@
   ./services/networking/kresd.nix
   ./services/networking/lambdabot.nix
   ./services/networking/legit.nix
+  ./services/networking/liberaforms.nix
   ./services/networking/libreswan.nix
   ./services/networking/livekit-ingress.nix
   ./services/networking/livekit.nix
diff --git a/nixos/modules/services/networking/liberaforms.nix b/nixos/modules/services/networking/liberaforms.nix
new file mode 100644
index 000000000000..6f934daa5ef9
--- /dev/null
+++ b/nixos/modules/services/networking/liberaforms.nix
@@ -0,0 +1,78 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.liberaforms;
+in
+{
+  options.services.liberaforms = {
+    enable = lib.mkEnableOption "LiberaForms";
+    package = lib.mkPackageOption pkgs "liberaforms" { };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = lib.types.attrsOf lib.types.str;
+        options = { };
+      };
+      default = { };
+      description = ''
+        Configuration for LiberaForms, which will be passed as environment variables.
+        See <https://codeberg.org/LiberaForms/server/src/branch/main/dotenv.example>.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.liberaforms = {
+      description = "LiberaForms";
+      wantedBy = [ "multi-user.target" ];
+      requires = [ "postgresql.service" ];
+      after = [
+        "network.target"
+        "postgresql.service"
+      ];
+      environment = {
+        PGHOST = "/run/postgresql";
+        PGDATABASE = "liberaforms";
+        TMP_DIR = "/tmp";
+        LOG_DIR = "/var/log/liberaforms";
+        UPLOADS_DIR = "/var/lib/liberaforms/uploads";
+      }
+      // cfg.settings;
+      serviceConfig = {
+        User = "liberaforms";
+        Group = "liberaforms";
+        ExecStart = lib.getExe cfg.package;
+        CacheDirectory = "liberaforms";
+        LogsDirectory = "liberaforms";
+        StateDirectory = "liberaforms";
+        WorkingDirectory = "%S/liberaforms";
+      };
+      preStart = ''
+        ${lib.getExe' cfg.package "liberaforms-flask"} database upgrade
+      '';
+    };
+
+    services.postgresql = {
+      enable = true;
+      ensureUsers = [
+        {
+          name = "liberaforms";
+          ensureDBOwnership = true;
+        }
+      ];
+      ensureDatabases = [ "liberaforms" ];
+    };
+
+    users = {
+      groups.liberaforms = { };
+      users.liberaforms = {
+        isSystemUser = true;
+        group = "liberaforms";
+      };
+    };
+  };
+}
