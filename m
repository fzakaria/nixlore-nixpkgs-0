From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] nixos/systemd: restore patch that broke networkd everything
Date: Thu, 08 Oct 2026 18:10:42 +0000
Message-ID: <571813.patch.7dd02a6f8e18@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/7dd02a6f8e185e6fa908e3b9e11c141ede972859
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/boot/systemd-search-path.patch     | 22 +++++++++++++++++++
 nixos/modules/system/boot/systemd.nix         | 18 ++++++++++++++-
 2 files changed, 39 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/system/boot/systemd-search-path.patch

diff --git a/nixos/modules/system/boot/systemd-search-path.patch b/nixos/modules/system/boot/systemd-search-path.patch
new file mode 100644
index 000000000000..5ee8bce4f051
--- /dev/null
+++ b/nixos/modules/system/boot/systemd-search-path.patch
@@ -0,0 +1,22 @@
+diff --git a/src/basic/constants.h b/src/basic/constants.h
+index 475d8bf79a..fa11813911 100644
+--- a/src/basic/constants.h
++++ b/src/basic/constants.h
+@@ -40,13 +40,15 @@
+         "/etc/" n "\0"                          \
+         "/run/" n "\0"                          \
+         "/usr/local/lib/" n "\0"                \
+-        "/usr/lib/" n "\0"
++        "/usr/lib/" n "\0"                      \
++        PREFIX "/lib/" n "\0"
+ 
+ #define CONF_PATHS(n)                           \
+         "/etc/" n,                              \
+         "/run/" n,                              \
+         "/usr/local/lib/" n,                    \
+-        "/usr/lib/" n
++        "/usr/lib/" n,                          \
++        PREFIX "/lib/" n
+ 
+ #define CONF_PATHS_STRV(n)                      \
+         STRV_MAKE(CONF_PATHS(n))
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index a2078f1ce456..728b9777a545 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -259,7 +259,23 @@ in
 
   options.systemd = {
 
-    package = mkPackageOption pkgs "systemd" { };
+    package = mkPackageOption pkgs "systemd" {} // {
+      # HORRIBLE HACK
+      # Put back the patch that completely broke most networkd setups.
+      # This needs to be reverted and either reinstated in the package
+      # proper, or fixed within the networkd NixOS module, but right now
+      # we just need things to stop being on fire. -K900
+      #
+      # DO NOT remove this without verifying at least
+      # nixosTests.predictable-interface-names.predictableNetworkdSystemdStage1
+      apply =
+        pkg:
+        pkg.overrideAttrs (prevAttrs: {
+          patches = prevAttrs.patches or [ ] ++ [
+            ./systemd-search-path.patch
+          ];
+        });
+    };
 
     enableStrictShellChecks = mkEnableOption "" // {
       description = ''
