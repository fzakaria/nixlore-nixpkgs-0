From: "Patrick Hobusch" <patrick@hobusch.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valhalla: fix missing libsodium in RUNPATH
Date: Wed, 25 Nov 2026 21:17:29 +0000
Message-ID: <593286.patch.46c1c0947f1c@nixpkgs.nixlore.dev>
In-Reply-To: <593286@nixpkgs.nixlore.dev>
References: <593286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593286/commits/46c1c0947f1c99227768530fb6287ab4e1b9f4b1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.2)
(cherry picked from commit bfebfb5937dd583644afa0cf8a3ed8930d2b4fc1)
---
 pkgs/by-name/va/valhalla/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/va/valhalla/package.nix b/pkgs/by-name/va/valhalla/package.nix
index f5e05ed9a1f5..559dc1e6725f 100644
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
