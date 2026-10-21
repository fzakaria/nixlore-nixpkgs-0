From: "Guy Boldon" <gb@guyboldon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] coolercontrol: 5.0.1 -> 5.1.1
Date: Wed, 21 Oct 2026 10:45:27 +0000
Message-ID: <576778.patch.026125c1dd6d@nixpkgs.nixlore.dev>
In-Reply-To: <576778@nixpkgs.nixlore.dev>
References: <576778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576778/commits/026125c1dd6dd5a6385def83310b67b6ba226511
X-GitHub-Login: codifryed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/coolercontrol.nix      | 32 ++++++++++++++++++-
 .../coolercontrol/coolercontrol-ui-data.nix   |  2 +-
 .../system/coolercontrol/coolercontrold.nix   |  6 ++--
 .../system/coolercontrol/default.nix          |  4 +--
 4 files changed, 37 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/programs/coolercontrol.nix b/nixos/modules/programs/coolercontrol.nix
index 7103526d79b5..90ad9d8b7a86 100644
--- a/nixos/modules/programs/coolercontrol.nix
+++ b/nixos/modules/programs/coolercontrol.nix
@@ -7,12 +7,20 @@
 
 let
   cfg = config.programs.coolercontrol;
+  pluginUser = "cc-plugin-user";
 in
 {
   ##### interface
   options = {
     programs.coolercontrol = {
       enable = lib.mkEnableOption "CoolerControl GUI & its background services";
+
+      plugins.enable = lib.mkEnableOption ''
+        support for CoolerControl service plugins.
+
+        Declares the `${pluginUser}` system user and group that unprivileged plugins run
+        as.
+      '';
     };
   };
 
@@ -39,10 +47,32 @@ in
 
           # https://github.com/NixOS/nixpkgs/issues/81138
           services = {
-            coolercontrold.wantedBy = [ "multi-user.target" ];
+            coolercontrold = {
+              wantedBy = [ "multi-user.target" ];
+
+              # The daemon writes a unit file per service plugin, then reloads and starts
+              # it. Its default target, /etc/systemd/system, is a symlink into the store
+              # here, so the write fails. /run/systemd/system is writable and systemd
+              # searches it ahead of /etc. Units there do not survive a reboot, which is
+              # fine: the daemon rewrites them for every plugin on each start.
+              environment.CC_SERVICE_DIR = "/run/systemd/system";
+            };
           };
         };
       }
+
+      # Service plugins
+      (lib.mkIf cfg.plugins.enable {
+        users.users.${pluginUser} = {
+          isSystemUser = true;
+          group = pluginUser;
+          description = "CoolerControl unprivileged plugin user";
+        };
+
+        # A plugin unit sets both User= and Group= to this name, and the daemon chowns
+        # plugin directories to `${pluginUser}:${pluginUser}`.
+        users.groups.${pluginUser} = { };
+      })
     ]
   );
 
diff --git a/pkgs/applications/system/coolercontrol/coolercontrol-ui-data.nix b/pkgs/applications/system/coolercontrol/coolercontrol-ui-data.nix
index ac9179071d5f..90b2c476ea62 100644
--- a/pkgs/applications/system/coolercontrol/coolercontrol-ui-data.nix
+++ b/pkgs/applications/system/coolercontrol/coolercontrol-ui-data.nix
@@ -12,7 +12,7 @@ buildNpmPackage {
   sourceRoot = "${src.name}/coolercontrol-ui";
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-7yYI4tAoCeZvm4x5BGUN/bnDExKqxrM9VOD+tO1C6Hc=";
+  npmDepsHash = "sha256-hVbvYrPcqvoOGB6QTNISGbFYErLCo2MIKy+AwJLpbcc=";
 
   postBuild = ''
     cp -r dist $out
diff --git a/pkgs/applications/system/coolercontrol/coolercontrold.nix b/pkgs/applications/system/coolercontrol/coolercontrold.nix
index e742954c8791..70db66e71083 100644
--- a/pkgs/applications/system/coolercontrol/coolercontrold.nix
+++ b/pkgs/applications/system/coolercontrol/coolercontrold.nix
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage {
   inherit version src;
   sourceRoot = "${src.name}/coolercontrold";
 
-  cargoHash = "sha256-tbGNVyYrTRmxOqVM7mjNgwZXXcUY205mKuFjrptr+m4=";
+  cargoHash = "sha256-AyO5XgIicG9zs9RXg6JgrIvqgq7f7LGSWVUk9BCa7EM=";
 
   buildInputs = [
     hwdata
@@ -49,8 +49,8 @@ rustPlatform.buildRustPackage {
     cp -R ${coolercontrol.coolercontrol-ui-data}/* resources/app/
 
     # Hardcode a shell
-    substituteInPlace daemon/src/repositories/utils.rs \
-      --replace-fail 'Command::new("sh")' 'Command::new("${runtimeShell}")'
+    substituteInPlace cc-detect/src/shell_command.rs \
+      --replace-fail 'SHELL: &str = "/bin/sh"' 'SHELL: &str = "${runtimeShell}"'
   '';
 
   postInstall = ''
diff --git a/pkgs/applications/system/coolercontrol/default.nix b/pkgs/applications/system/coolercontrol/default.nix
index 1ebb7a659d81..b6659abbabc1 100644
--- a/pkgs/applications/system/coolercontrol/default.nix
+++ b/pkgs/applications/system/coolercontrol/default.nix
@@ -5,13 +5,13 @@
 }:
 
 let
-  version = "5.0.1";
+  version = "5.1.1";
 
   src = fetchFromGitLab {
     owner = "coolercontrol";
     repo = "coolercontrol";
     tag = version;
-    hash = "sha256-48hgLZ1tyojGJFsz9ZQKC03QMrUAFuH33Z/LOXYl/aI=";
+    hash = "sha256-XlMlu39tboZN/9qVIORv5yobbHXkxNzyNqxQl0wc8Ro=";
   };
 
   meta = {
