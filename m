From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/nextcloud: accept flavor everywhere, but reject containers when not supported
Date: Sat, 14 Nov 2026 18:40:51 +0000
Message-ID: <588299.patch.a61368db4489@nixpkgs.nixlore.dev>
In-Reply-To: <588299@nixpkgs.nixlore.dev>
References: <588299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588299/commits/a61368db44891694a989f802417b6116c73cd83b
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The entire wrapper is built to support both, however some tests require
the VM backend, so we make sure with an assertion that this is rejected.
---
 nixos/tests/nextcloud/basic.nix          | 26 ++++++++++++++++++------
 nixos/tests/nextcloud/home-bindmount.nix |  5 ++++-
 nixos/tests/nextcloud/home-mount.nix     |  5 ++++-
 3 files changed, 28 insertions(+), 8 deletions(-)

diff --git a/nixos/tests/nextcloud/basic.nix b/nixos/tests/nextcloud/basic.nix
index 59123fa35306..1177fd292ac2 100644
--- a/nixos/tests/nextcloud/basic.nix
+++ b/nixos/tests/nextcloud/basic.nix
@@ -2,10 +2,20 @@
   name,
   testBase,
   package,
+  flavor ? "nodes",
   ...
 }:
 
-{ config, lib, pkgs, ... }:
+assert flavor == "nodes";
+
+args@{
+  config,
+  lib,
+  pkgs,
+  nodes,
+  containers,
+  ...
+}:
 {
   inherit name;
   meta = {
@@ -14,7 +24,7 @@
 
   imports = [ testBase ];
 
-  nodes = {
+  ${flavor} = {
     # The only thing the client needs to do is download a file.
     client =
       { pkgs, ... }:
@@ -73,7 +83,7 @@
   };
 
   test-helpers.extraTests =
-    { nodes, ... }:
+    { ... }:
     let
       findInClosure =
         what: drv:
@@ -89,13 +99,17 @@
             test -e graph
             grep "$what" graph >$out || true
           '';
-      nexcloudWithImagick = findInClosure "imagick" nodes.nextcloud.system.build.vm;
-      nextcloudWithoutImagick = findInClosure "imagick" nodes.nextcloud.specialisation.withoutMagick.configuration.system.build.vm;
+      nexcloudWithImagick = findInClosure "imagick" args.${flavor}.nextcloud.system.build.vm;
+      nextcloudWithoutImagick =
+        findInClosure "imagick"
+          args.${flavor}.nextcloud.specialisation.withoutMagick.configuration.system.build.vm;
     in
     # python
     ''
       with subtest("File is in proper nextcloud home"):
-          nextcloud.succeed("test -f ${nodes.nextcloud.services.nextcloud.datadir}/data/root/files/test-shared-file")
+          nextcloud.succeed("test -f ${
+            args.${flavor}.nextcloud.services.nextcloud.datadir
+          }/data/root/files/test-shared-file")
 
       with subtest("Closure checks"):
           assert open("${nexcloudWithImagick}").read() != ""
diff --git a/nixos/tests/nextcloud/home-bindmount.nix b/nixos/tests/nextcloud/home-bindmount.nix
index c98f76010b9f..b0b295dd1fda 100644
--- a/nixos/tests/nextcloud/home-bindmount.nix
+++ b/nixos/tests/nextcloud/home-bindmount.nix
@@ -2,9 +2,12 @@
   name,
   testBase,
   package,
+  flavor ? "nodes",
   ...
 }:
 
+assert flavor == "nodes";
+
 { pkgs, lib, ... }:
 {
   inherit name;
@@ -12,7 +15,7 @@
 
   imports = [ testBase ];
 
-  nodes.nextcloud = { pkgs, ... }: {
+  ${flavor}.nextcloud = { pkgs, ... }: {
     # Make sure that inside our tmpfs mount an actual directory for Nextcloud exists.
     boot.initrd.systemd.tmpfiles.settings."nextcloud"."/sysroot/mnt/nextcloud".d = { };
 
diff --git a/nixos/tests/nextcloud/home-mount.nix b/nixos/tests/nextcloud/home-mount.nix
index aa53e5eba5ff..aab4bf9a77a2 100644
--- a/nixos/tests/nextcloud/home-mount.nix
+++ b/nixos/tests/nextcloud/home-mount.nix
@@ -2,9 +2,12 @@
   name,
   testBase,
   package,
+  flavor ? "nodes",
   ...
 }:
 
+assert flavor == "nodes";
+
 { config, lib, ... }:
 {
   inherit name;
@@ -12,7 +15,7 @@
 
   imports = [ testBase ];
 
-  nodes.nextcloud = { pkgs, ... }: {
+  ${flavor}.nextcloud = { pkgs, ... }: {
     fileSystems."/mnt" = {
       fsType = "tmpfs";
       device = "tmpfs";
