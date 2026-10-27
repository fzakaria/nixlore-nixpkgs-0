From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib.services: factor out sub-services.nix
Date: Tue, 27 Oct 2026 19:28:29 +0000
Message-ID: <579760.patch.f8255c9454cb@nixpkgs.nixlore.dev>
In-Reply-To: <579760@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760/commits/f8255c9454cbbb48db830d8dd4cdf85330e33b79
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like just overhead for now, but doing this the aspect
oriented way will make sense when reference support is added next.
---
 lib/services/service.nix      | 32 +++++++++++++++-----------------
 lib/services/sub-services.nix | 24 ++++++++++++++++++++++++
 2 files changed, 39 insertions(+), 17 deletions(-)
 create mode 100644 lib/services/sub-services.nix

diff --git a/lib/services/service.nix b/lib/services/service.nix
index b344075e4c33..ef45e112dcf2 100644
--- a/lib/services/service.nix
+++ b/lib/services/service.nix
@@ -45,25 +45,9 @@ in
     ../modules/generic/meta-maintainers.nix
     ../modules/generic/assertions.nix
     (lib.modules.importApply ./config-data.nix { inherit pkgs; })
+    ./sub-services.nix
   ];
   options = {
-    services = mkOption {
-      type = types.attrsOf (
-        types.submoduleWith {
-          modules = [
-            (lib.modules.importApply ./service.nix { inherit pkgs; })
-          ];
-        }
-      );
-      description = ''
-        A collection of [modular services](https://nixos.org/manual/nixos/unstable/#modular-services) that are configured in one go.
-
-        You could consider the sub-service relationship to be an ownership relation.
-        It **does not** automatically create any other relationship between services (e.g. systemd slices), unless perhaps such a behavior is explicitly defined and enabled in another option.
-      '';
-      default = { };
-      visible = "shallow";
-    };
     process = {
       argv = mkOption {
         type = types.listOf pathOrStr;
@@ -201,6 +185,20 @@ in
         Notification protocol that this service supports with the underlying service manager.
       '';
     };
+
+    # Declared in `./sub-services.nix`.
+    services = mkOption {
+      type = types.attrsOf (
+        types.submoduleWith {
+          modules = [
+            # Pass pkgs to the sub-services too. We don't want to expose our
+            # specific pkgs to user modules so that we don't create implicit
+            # dependencies, and users can bring their own nixpkgs.
+            (lib.modules.importApply ./service.nix { inherit pkgs; })
+          ];
+        }
+      );
+    };
   };
 
   config = {
diff --git a/lib/services/sub-services.nix b/lib/services/sub-services.nix
new file mode 100644
index 000000000000..a89ebd7b1b57
--- /dev/null
+++ b/lib/services/sub-services.nix
@@ -0,0 +1,24 @@
+{ lib, ... }:
+let
+  inherit (lib) mkOption types;
+in
+{
+  options = {
+    services = mkOption {
+      type = types.attrsOf (
+        types.submoduleWith {
+          # Declared elsewhere
+          modules = [ ];
+        }
+      );
+      description = ''
+        A collection of [modular services](https://nixos.org/manual/nixos/unstable/#modular-services) that are configured in one go.
+
+        You could consider the sub-service relationship to be an ownership relation.
+        It **does not** automatically create any other relationship between services (e.g. systemd slices), unless perhaps such a behavior is explicitly defined and enabled in another option.
+      '';
+      default = { };
+      visible = "shallow";
+    };
+  };
+}
