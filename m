From: "Patrick Hobusch" <patrick@hobusch.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valhalla: fix missing libsodium in RUNPATH
Date: Tue, 17 Nov 2026 14:24:28 +0000
Message-ID: <589535.patch.bfebfb5937dd@nixpkgs.nixlore.dev>
In-Reply-To: <589535@nixpkgs.nixlore.dev>
References: <589535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589535/commits/bfebfb5937dd583644afa0cf8a3ed8930d2b4fc1
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.2)
---
 pkgs/by-name/va/valhalla/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/va/valhalla/package.nix b/pkgs/by-name/va/valhalla/package.nix
index 73f240c6e051..13ff4ea6db5a 100644
--- a/pkgs/by-name/va/valhalla/package.nix
+++ b/pkgs/by-name/va/valhalla/package.nix
@@ -10,6 +10,7 @@
   expat,
   geos,
   libgeotiff,
+  libsodium,
   libspatialite,
   libtiff,
   luajit,
@@ -67,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     cxxopts
     expat
     libgeotiff
+    libsodium
     libtiff
     lz4
     openssl
@@ -89,6 +91,10 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     tests = {
       pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+        command = "valhalla_service --version";
+      };
     };
     updateScript = nix-update-script { };
   };
