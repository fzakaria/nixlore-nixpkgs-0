From: "themadbit" <marktanui75@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] modular-services: init pkgs.holo-daemon.services
Date: Sat, 20 Jun 2026 09:49:34 +0000
Message-ID: <533562.patch.03e90e51b56d@nixpkgs.nixlore.dev>
In-Reply-To: <533562@nixpkgs.nixlore.dev>
References: <533562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533562/commits/03e90e51b56d15e301afce54a25607c0aca4f169
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1a35a413ac3af3711546761d05a9484f9262f4c9)
---
 pkgs/by-name/ho/holo-daemon/package.nix |  15 ++-
 pkgs/by-name/ho/holo-daemon/service.nix | 133 ++++++++++++++++++++++++
 2 files changed, 146 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ho/holo-daemon/service.nix

diff --git a/pkgs/by-name/ho/holo-daemon/package.nix b/pkgs/by-name/ho/holo-daemon/package.nix
index 5889281c5363..6f4338c29970 100644
--- a/pkgs/by-name/ho/holo-daemon/package.nix
+++ b/pkgs/by-name/ho/holo-daemon/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   protobuf,
   pcre2,
+  pkgs,
   nix-update-script,
 }:
 
@@ -20,8 +21,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-zZrse46NJb8gD4BtM20FfdtRdxVNLZ+/51dy2nuiOd8=";
   };
 
-  passthru.updateScript = nix-update-script { };
-
   cargoHash = "sha256-cHJzwI7FDVA1iwqg+x9sMlao22SGQoOuq+MB0XtYsEc=";
 
   # Use rust nightly features
@@ -36,6 +35,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pcre2
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+    services.default = {
+      imports = [
+        (lib.modules.importApply ./service.nix {
+          inherit pkgs;
+        })
+      ];
+      holo-daemon.package = lib.mkDefault finalAttrs.finalPackage;
+    };
+  };
+
   meta = {
     description = "`holo` daemon that provides the routing protocols, tools and policies";
     homepage = "https://github.com/holo-routing/holo";
diff --git a/pkgs/by-name/ho/holo-daemon/service.nix b/pkgs/by-name/ho/holo-daemon/service.nix
new file mode 100644
index 000000000000..124a1fa30719
--- /dev/null
+++ b/pkgs/by-name/ho/holo-daemon/service.nix
@@ -0,0 +1,133 @@
+# Non-module dependencies (`importApply`)
+{ pkgs }:
+
+# Service module
+{
+  config,
+  lib,
+  ...
+}:
+let
+  inherit (lib)
+    mkPackageOption
+    mkOption
+    types
+    ;
+  cfg = config.holo-daemon;
+  format = pkgs.formats.toml { };
+  configFile = format.generate "holod.toml" cfg.settings;
+in
+{
+  _class = "service";
+
+  options.holo-daemon = {
+    package = mkPackageOption pkgs "holo-daemon" { };
+    settings = mkOption {
+      type = types.submodule {
+        freeformType = format.type;
+        options = {
+          user = mkOption {
+            type = types.str;
+            description = "User for the holo daemon";
+            default = "holo";
+          };
+          group = mkOption {
+            type = types.str;
+            description = "Group for the holo daemon";
+            default = "holo";
+          };
+          # Needs to be writable by @user or @group
+          database_path = mkOption {
+            type = types.str;
+            description = "Path to the holo database";
+            default = "/var/run/holod/holod.db";
+          };
+          logging = mkOption {
+            type = types.submodule {
+              freeformType = format.type;
+              options = {
+                journald = mkOption {
+                  type = types.submodule {
+                    options = {
+                      enabled = mkOption {
+                        type = types.bool;
+                        description = "Enable or disable journald logging";
+                        default = true;
+                      };
+                    };
+                  };
+                  description = "Journald logging configuration";
+                  default = { };
+                };
+                file = mkOption {
+                  type = types.submodule {
+                    options = {
+                      enabled = mkOption {
+                        type = types.bool;
+                        description = "Enable or disable file logging";
+                        default = true;
+                      };
+                      dir = mkOption {
+                        type = types.str;
+                        description = "Directory for log files";
+                        default = "/var/log/";
+                      };
+                      name = mkOption {
+                        type = types.str;
+                        description = "Name of the log file";
+                        default = "holod.log";
+                      };
+                    };
+                  };
+                  description = "File logging configuration";
+                  default = { };
+                };
+              };
+            };
+            description = "Logging configuration for the holo daemon";
+            default = { };
+          };
+          plugins = mkOption {
+            type = types.submodule {
+              freeformType = format.type;
+              options = {
+                grpc = mkOption {
+                  type = types.submodule {
+                    options = {
+                      enabled = mkOption {
+                        type = types.bool;
+                        description = "Enable or disable gRPC plugin";
+                        default = true;
+                      };
+                      address = mkOption {
+                        type = types.str;
+                        description = "gRPC server listening address";
+                        default = "[::]:50051";
+                      };
+                    };
+                  };
+                  description = "gRPC plugin configuration";
+                  default = { };
+                };
+              };
+            };
+            description = "Plugin configuration for the holo daemon";
+            default = { };
+          };
+        };
+      };
+      description = "Configuration for the holo daemon";
+      default = { };
+    };
+  };
+
+  config = {
+    process.argv = [
+      "${cfg.package}/bin/holod"
+      "-c"
+      configFile
+    ];
+  };
+
+  meta.maintainers = with lib.maintainers; [ themadbit ];
+}
