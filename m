From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] nixos/config-file-option: move to modules/image
Date: Tue, 23 Jun 2026 16:13:06 +0000
Message-ID: <534637.patch.d4736abacc30@nixpkgs.nixlore.dev>
In-Reply-To: <534637@nixpkgs.nixlore.dev>
References: <534637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534637/commits/d4736abacc30376e35750c6b529f05f1199bfe48
X-GitHub-Login: DazWorrall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/maintainers/scripts/ec2/amazon-image.nix       |  2 +-
 nixos/modules/image/config-file-option.nix           | 12 ++++++++++++
 nixos/modules/virtualisation/azure-image.nix         |  2 +-
 nixos/modules/virtualisation/config-file-option.nix  | 12 ------------
 .../modules/virtualisation/google-compute-image.nix  |  2 +-
 5 files changed, 15 insertions(+), 15 deletions(-)
 create mode 100644 nixos/modules/image/config-file-option.nix
 delete mode 100644 nixos/modules/virtualisation/config-file-option.nix

diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index 3a9fdcbaac60..cb4bc448a9a8 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -31,7 +31,7 @@ in
 {
   imports = [
     ../../../modules/virtualisation/amazon-image.nix
-    ../../../modules/virtualisation/config-file-option.nix
+    ../../../modules/image/config-file-option.nix
     ../../../modules/virtualisation/disk-size-option.nix
     ../../../modules/image/file-options.nix
     (lib.mkRenamedOptionModuleWith {
diff --git a/nixos/modules/image/config-file-option.nix b/nixos/modules/image/config-file-option.nix
new file mode 100644
index 000000000000..033987f93b2b
--- /dev/null
+++ b/nixos/modules/image/config-file-option.nix
@@ -0,0 +1,12 @@
+{ lib, ... }:
+
+{
+  options.virtualisation.configFile = lib.mkOption {
+    type = lib.types.path;
+    description = ''
+      A path to a NixOS configuration file which will be placed at
+      `/etc/nixos/configuration.nix` in generated virtual machine images and
+      used when switching to a new configuration.
+    '';
+  };
+}
diff --git a/nixos/modules/virtualisation/azure-image.nix b/nixos/modules/virtualisation/azure-image.nix
index 7b228a390d9f..ee46ae5fe4d7 100644
--- a/nixos/modules/virtualisation/azure-image.nix
+++ b/nixos/modules/virtualisation/azure-image.nix
@@ -12,7 +12,7 @@ in
 {
   imports = [
     ./azure-common.nix
-    ./config-file-option.nix
+    ../image/config-file-option.nix
     ./disk-size-option.nix
     ../image/file-options.nix
     (lib.mkRenamedOptionModuleWith {
diff --git a/nixos/modules/virtualisation/config-file-option.nix b/nixos/modules/virtualisation/config-file-option.nix
deleted file mode 100644
index 033987f93b2b..000000000000
--- a/nixos/modules/virtualisation/config-file-option.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{ lib, ... }:
-
-{
-  options.virtualisation.configFile = lib.mkOption {
-    type = lib.types.path;
-    description = ''
-      A path to a NixOS configuration file which will be placed at
-      `/etc/nixos/configuration.nix` in generated virtual machine images and
-      used when switching to a new configuration.
-    '';
-  };
-}
diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
index 53d577bc04de..7b43b7d72350 100644
--- a/nixos/modules/virtualisation/google-compute-image.nix
+++ b/nixos/modules/virtualisation/google-compute-image.nix
@@ -21,7 +21,7 @@ in
 
   imports = [
     ./google-compute-config.nix
-    ./config-file-option.nix
+    ../image/config-file-option.nix
     ./disk-size-option.nix
     ../image/file-options.nix
     (lib.mkRenamedOptionModuleWith {
