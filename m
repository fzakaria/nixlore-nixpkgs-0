From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] backrest.services.default: init
Date: Sun, 12 Jul 2026 11:33:22 +0000
Message-ID: <541020.patch.03192c5f9447@nixpkgs.nixlore.dev>
In-Reply-To: <541020@nixpkgs.nixlore.dev>
References: <541020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541020/commits/03192c5f9447b9957aaa8160bfa2dc77946de76a
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../misc/documentation/modular-services.nix   |  1 +
 pkgs/by-name/ba/backrest/package.nix          |  4 +
 pkgs/by-name/ba/backrest/service.nix          | 92 +++++++++++++++++++
 3 files changed, 97 insertions(+)
 create mode 100644 pkgs/by-name/ba/backrest/service.nix

diff --git a/nixos/modules/misc/documentation/modular-services.nix b/nixos/modules/misc/documentation/modular-services.nix
index 102fa396a758..6438ab530caa 100644
--- a/nixos/modules/misc/documentation/modular-services.nix
+++ b/nixos/modules/misc/documentation/modular-services.nix
@@ -23,6 +23,7 @@ let
         fakeSubmodule pkgs.autopush-rs.services.autoconnect;
       "<imports = [ pkgs.autopush-rs.services.autoendpoint ]>" =
         fakeSubmodule pkgs.autopush-rs.services.autoendpoint;
+      "<imports = [ pkgs.backrest.services.default ]>" = fakeSubmodule pkgs.backrest.services.default;
       "<imports = [ pkgs.ghostunnel.services.default ]>" = fakeSubmodule pkgs.ghostunnel.services.default;
       "<imports = [ pkgs.ktls-utils.services.default ]>" = fakeSubmodule pkgs.ktls-utils.services.default;
       "<imports = [ pkgs.php.services.default ]>" = fakeSubmodule pkgs.php.services.default;
diff --git a/pkgs/by-name/ba/backrest/package.nix b/pkgs/by-name/ba/backrest/package.nix
index 9157c8e337a5..738b46aecf20 100644
--- a/pkgs/by-name/ba/backrest/package.nix
+++ b/pkgs/by-name/ba/backrest/package.nix
@@ -194,6 +194,10 @@ buildGoModule (finalAttrs: {
       })
       ./update-inlang-plugins.sh
     ];
+    services.default = {
+      imports = [ (lib.modules.importApply ./service.nix { }) ];
+      backrest.package = finalAttrs.finalPackage;
+    };
   };
 
   meta = {
diff --git a/pkgs/by-name/ba/backrest/service.nix b/pkgs/by-name/ba/backrest/service.nix
new file mode 100644
index 000000000000..4e30b397cac7
--- /dev/null
+++ b/pkgs/by-name/ba/backrest/service.nix
@@ -0,0 +1,92 @@
+# Non-module dependencies (`importApply`)
+{ }:
+
+# Service module
+{
+  lib,
+  config,
+  options,
+  ...
+}:
+let
+  inherit (lib)
+    getExe
+    mkOption
+    types
+    ;
+  cfg = config.backrest;
+in
+{
+  # https://nixos.org/manual/nixos/unstable/#modular-services
+  _class = "service";
+
+  options = {
+    backrest = {
+      package = mkOption {
+        description = "Package to use for backrest.";
+        defaultText = "The backrest package that provided this module.";
+        type = types.package;
+      };
+
+      address = mkOption {
+        description = "Address to listen on.";
+        type = types.str;
+        default = "127.0.0.1";
+      };
+
+      port = mkOption {
+        description = "Port to listen on.";
+        type = types.port;
+        default = 9898;
+      };
+
+      dataDir = mkOption {
+        description = "Directory for internal data.";
+        type = types.str;
+        default = "/var/lib/backrest";
+      };
+
+      configPath = mkOption {
+        description = "Path to config.json.";
+        type = types.nullOr types.str;
+        default = null;
+      };
+
+      extraArgs = mkOption {
+        description = "Extra arguments to pass to backrest.";
+        type = types.listOf types.str;
+        default = [ ];
+      };
+    };
+  };
+
+  config = {
+    process.argv = [
+      (getExe cfg.package)
+      "-bind-address"
+      "${cfg.address}:${toString cfg.port}"
+      "-data-dir"
+      cfg.dataDir
+    ]
+    ++ lib.optionals (cfg.configPath != null) [
+      "-config-file"
+      cfg.configPath
+    ]
+    ++ cfg.extraArgs;
+  }
+  // lib.optionalAttrs (options ? systemd) {
+    systemd.service = {
+      after = [ "network.target" ];
+      wants = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Restart = "always";
+        DynamicUser = true;
+        StateDirectory = "backrest";
+        Environment = "HOME=${cfg.dataDir}";
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ phanirithvij ];
+}
