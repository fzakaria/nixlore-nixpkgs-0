From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] gns3-server: build static busybox without pkgsStatic
Date: Tue, 10 Nov 2026 16:40:59 +0000
Message-ID: <586239.patch.d55949be1128@nixpkgs.nixlore.dev>
In-Reply-To: <586239@nixpkgs.nixlore.dev>
References: <586239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586239/commits/d55949be11285c88332419c8c4faa9d83dbb19e1
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `busybox.override { enableStatic = true; useMusl = ...; }` instead of
`pkgsStatic.busybox`, so that busybox is built with the regular stdenv
instead of requiring the whole pkgsStatic musl cross toolchain.

This reduces the build closure by ~1 GiB (29 fewer derivations). The
runtime closure is unchanged.
---
 pkgs/by-name/gn/gns3-server/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gns3-server/package.nix b/pkgs/by-name/gn/gns3-server/package.nix
index b8a129075464..88512e10e4a6 100644
--- a/pkgs/by-name/gn/gns3-server/package.nix
+++ b/pkgs/by-name/gn/gns3-server/package.nix
@@ -1,9 +1,10 @@
 {
+  busybox,
   fetchFromGitHub,
   gns3-server,
   lib,
+  musl,
   nixosTests,
-  pkgsStatic,
   python3Packages,
   stdenv,
   testers,
@@ -12,6 +13,12 @@
   writeScript,
 }:
 
+let
+  busybox-static = busybox.override {
+    enableStatic = true;
+    useMusl = lib.meta.availableOn stdenv.hostPlatform musl;
+  };
+in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gns3-server";
   version = "2.2.61";
@@ -26,7 +33,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   # GNS3 2.2 requires a static BusyBox for the Docker integration
   prePatch = ''
-    cp ${pkgsStatic.busybox}/bin/busybox gns3server/compute/docker/resources/bin/busybox
+    cp ${busybox-static}/bin/busybox gns3server/compute/docker/resources/bin/busybox
   '';
 
   pythonRelaxDeps = [
