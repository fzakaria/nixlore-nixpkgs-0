From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nixos/incus: drop option to gate bucket support
Date: Sat, 02 May 2026 11:46:10 +0000
Message-ID: <515853.patch.622550161e19@nixpkgs.nixlore.dev>
In-Reply-To: <515853@nixpkgs.nixlore.dev>
References: <515853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515853/commits/622550161e19630364c8d138df425af02724df2c
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 442655157820f3985ff5c041b159fc5272e485ed.
---
 nixos/modules/virtualisation/incus.nix | 21 ++++++++++-----------
 nixos/tests/incus/incus-tests.nix      |  1 -
 2 files changed, 10 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
index a0842be7e93d..985f477f9962 100644
--- a/nixos/modules/virtualisation/incus.nix
+++ b/nixos/modules/virtualisation/incus.nix
@@ -77,6 +77,10 @@ let
     ++ lib.optionals (lib.versionAtLeast cfg.package.version "6.11.0") [
       lego
     ]
+    ++ lib.optionals (lib.versionOlder cfg.package.version "7.0.0") [
+      minio
+      minio-client
+    ]
     ++ lib.optionals config.security.apparmor.enable [
       apparmor-bin-utils
 
@@ -97,10 +101,6 @@ let
     ]
     ++ lib.optionals nvidiaEnabled [
       libnvidia-container
-    ]
-    ++ lib.optionals cfg.bucketSupport [
-      minio
-      minio-client
     ];
 
   # https://github.com/lxc/incus/blob/cff35a29ee3d7a2af1f937cbb6cf23776941854b/internal/server/instance/drivers/driver_qemu.go#L123
@@ -213,13 +213,6 @@ in
         description = "The incus client package to use. This package is added to PATH.";
       };
 
-      bucketSupport = lib.mkOption {
-        type = lib.types.bool;
-        description = "Enable bucket support using minio, which is an insecure and unmaintained S3 provider.";
-        default = if lib.versionAtLeast config.system.stateVersion "26.11" then false else null;
-        defaultText = lib.literalExpression ''if lib.versionAtLeast config.system.stateVersion "26.11" then false else null;'';
-      };
-
       softDaemonRestart = lib.mkOption {
         type = lib.types.bool;
         default = true;
@@ -573,4 +566,10 @@ in
 
     virtualisation.lxc.lxcfs.enable = true;
   };
+
+  imports = [
+    (lib.mkRemovedOptionModule [ "virtualisation" "incus" "bucketSupport" ] ''
+      The option was only a temporary workaround to gate the insecure minio dependency until it could be dropped.
+    '')
+  ];
 }
diff --git a/nixos/tests/incus/incus-tests.nix b/nixos/tests/incus/incus-tests.nix
index 34cfdc63e219..b28eb12b2ef1 100644
--- a/nixos/tests/incus/incus-tests.nix
+++ b/nixos/tests/incus/incus-tests.nix
@@ -51,7 +51,6 @@ in
       incus = {
         enable = true;
         package = cfg.package;
-        bucketSupport = false;
 
         preseed = {
           networks = [
