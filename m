From: "eveeifyeve" <open-source@eveeifyeve.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.services: move the config-data to `modules/generic`
Date: Sat, 14 Nov 2026 20:13:40 +0000
Message-ID: <588326.patch.a2a8da9fe0a2@nixpkgs.nixlore.dev>
In-Reply-To: <588326@nixpkgs.nixlore.dev>
References: <588326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588326/commits/a2a8da9fe0a2f37c107a63d31816b7ac53843fb7
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules/generic/config-data-item.nix | 65 ++++++++++++++++++++++++
 lib/modules/generic/config-data.nix      | 47 +++++++++++++++++
 lib/services/config-data-item.nix        | 65 ------------------------
 lib/services/config-data.nix             | 47 -----------------
 lib/services/service.nix                 |  2 +-
 5 files changed, 113 insertions(+), 113 deletions(-)
 create mode 100644 lib/modules/generic/config-data-item.nix
 create mode 100644 lib/modules/generic/config-data.nix
 delete mode 100644 lib/services/config-data-item.nix
 delete mode 100644 lib/services/config-data.nix

diff --git a/lib/modules/generic/config-data-item.nix b/lib/modules/generic/config-data-item.nix
new file mode 100644
index 000000000000..44671b704d8d
--- /dev/null
+++ b/lib/modules/generic/config-data-item.nix
@@ -0,0 +1,65 @@
+# Tests in: ../../nixos/tests/modular-service-etc/test.nix
+# This file is a function that returns a module.
+pkgs:
+{
+  lib,
+  name,
+  config,
+  options,
+  ...
+}:
+let
+  inherit (lib) mkOption types;
+in
+{
+  options = {
+    enable = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Whether this configuration file should be generated.
+        This option allows specific configuration files to be disabled.
+      '';
+    };
+
+    name = mkOption {
+      type = types.str;
+      description = ''
+        Name of the configuration file (relative to the service's configuration directory). Defaults to the attribute name.
+      '';
+    };
+
+    path = mkOption {
+      type = types.str;
+      readOnly = true;
+      description = ''
+        The actual path where this configuration file will be available.
+        This is determined by the service manager implementation.
+
+        On NixOS it is an absolute path.
+        Other service managers may provide a relative path, in order to be unprivileged and/or relocatable.
+      '';
+    };
+
+    text = mkOption {
+      default = null;
+      type = types.nullOr types.lines;
+      description = "Text content of the configuration file.";
+    };
+
+    source = mkOption {
+      type = types.path;
+      description = "Path of the source file.";
+    };
+  };
+
+  config = {
+    name = lib.mkDefault name;
+    source = lib.mkIf (config.text != null) (
+      let
+        name' = "service-configdata-" + lib.replaceStrings [ "/" ] [ "-" ] name;
+      in
+      lib.mkDerivedConfig options.text (pkgs.writeText name')
+    );
+  };
+}
diff --git a/lib/modules/generic/config-data.nix b/lib/modules/generic/config-data.nix
new file mode 100644
index 000000000000..953574b8a04d
--- /dev/null
+++ b/lib/modules/generic/config-data.nix
@@ -0,0 +1,47 @@
+# Tests in: ../../nixos/tests/modular-service-etc/test.nix
+
+# Non-modular context provided by the modular services integration.
+{ pkgs }:
+
+# Configuration data support for portable services
+# This module provides configData for services, enabling configuration reloading
+# without terminating and restarting the service process.
+{
+  lib,
+  ...
+}:
+let
+  inherit (lib) mkOption types;
+  inherit (lib.modules) importApply;
+in
+{
+  options = {
+    configData = mkOption {
+      default = { };
+      example = lib.literalExpression ''
+        {
+          "server.conf" = {
+            text = '''
+              port = 8080
+              workers = 4
+            ''';
+          };
+          "ssl/cert.pem" = {
+            source = ./cert.pem;
+          };
+        }
+      '';
+      description = ''
+        Configuration data files for the service
+
+        These files are made available to the service and can be updated without restarting the service process, enabling configuration reloading.
+        The service manager implementation determines how these files are exposed to the service (e.g., via a specific directory path).
+        This path is available in the `path` sub-option for each `configData.<name>` entry.
+
+        This is particularly useful for services that support configuration reloading via signals (e.g., SIGHUP) or which pick up changes automatically, so that no downtime is required in order to reload the service.
+      '';
+
+      type = types.lazyAttrsOf (types.submodule (importApply ./config-data-item.nix pkgs));
+    };
+  };
+}
diff --git a/lib/services/config-data-item.nix b/lib/services/config-data-item.nix
deleted file mode 100644
index 44671b704d8d..000000000000
--- a/lib/services/config-data-item.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-# Tests in: ../../nixos/tests/modular-service-etc/test.nix
-# This file is a function that returns a module.
-pkgs:
-{
-  lib,
-  name,
-  config,
-  options,
-  ...
-}:
-let
-  inherit (lib) mkOption types;
-in
-{
-  options = {
-    enable = mkOption {
-      type = types.bool;
-      default = true;
-      description = ''
-        Whether this configuration file should be generated.
-        This option allows specific configuration files to be disabled.
-      '';
-    };
-
-    name = mkOption {
-      type = types.str;
-      description = ''
-        Name of the configuration file (relative to the service's configuration directory). Defaults to the attribute name.
-      '';
-    };
-
-    path = mkOption {
-      type = types.str;
-      readOnly = true;
-      description = ''
-        The actual path where this configuration file will be available.
-        This is determined by the service manager implementation.
-
-        On NixOS it is an absolute path.
-        Other service managers may provide a relative path, in order to be unprivileged and/or relocatable.
-      '';
-    };
-
-    text = mkOption {
-      default = null;
-      type = types.nullOr types.lines;
-      description = "Text content of the configuration file.";
-    };
-
-    source = mkOption {
-      type = types.path;
-      description = "Path of the source file.";
-    };
-  };
-
-  config = {
-    name = lib.mkDefault name;
-    source = lib.mkIf (config.text != null) (
-      let
-        name' = "service-configdata-" + lib.replaceStrings [ "/" ] [ "-" ] name;
-      in
-      lib.mkDerivedConfig options.text (pkgs.writeText name')
-    );
-  };
-}
diff --git a/lib/services/config-data.nix b/lib/services/config-data.nix
deleted file mode 100644
index 953574b8a04d..000000000000
--- a/lib/services/config-data.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-# Tests in: ../../nixos/tests/modular-service-etc/test.nix
-
-# Non-modular context provided by the modular services integration.
-{ pkgs }:
-
-# Configuration data support for portable services
-# This module provides configData for services, enabling configuration reloading
-# without terminating and restarting the service process.
-{
-  lib,
-  ...
-}:
-let
-  inherit (lib) mkOption types;
-  inherit (lib.modules) importApply;
-in
-{
-  options = {
-    configData = mkOption {
-      default = { };
-      example = lib.literalExpression ''
-        {
-          "server.conf" = {
-            text = '''
-              port = 8080
-              workers = 4
-            ''';
-          };
-          "ssl/cert.pem" = {
-            source = ./cert.pem;
-          };
-        }
-      '';
-      description = ''
-        Configuration data files for the service
-
-        These files are made available to the service and can be updated without restarting the service process, enabling configuration reloading.
-        The service manager implementation determines how these files are exposed to the service (e.g., via a specific directory path).
-        This path is available in the `path` sub-option for each `configData.<name>` entry.
-
-        This is particularly useful for services that support configuration reloading via signals (e.g., SIGHUP) or which pick up changes automatically, so that no downtime is required in order to reload the service.
-      '';
-
-      type = types.lazyAttrsOf (types.submodule (importApply ./config-data-item.nix pkgs));
-    };
-  };
-}
diff --git a/lib/services/service.nix b/lib/services/service.nix
index b344075e4c33..9965b6f371b7 100644
--- a/lib/services/service.nix
+++ b/lib/services/service.nix
@@ -44,7 +44,7 @@ in
   imports = [
     ../modules/generic/meta-maintainers.nix
     ../modules/generic/assertions.nix
-    (lib.modules.importApply ./config-data.nix { inherit pkgs; })
+    (lib.modules.importApply ../modules/generic/config-data.nix { inherit pkgs; })
   ];
   options = {
     services = mkOption {
