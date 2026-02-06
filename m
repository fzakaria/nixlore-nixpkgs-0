From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opentrack: 2026.1.0-unstable-2026-01-03 -> 2026.1.0-unstable-2026-01-24
Date: Fri, 06 Feb 2026 16:04:15 +0000
Message-ID: <487671.patch.0e94b069eea7@nixpkgs.nixlore.dev>
In-Reply-To: <487671@nixpkgs.nixlore.dev>
References: <487671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487671/commits/0e94b069eea70f3ff2ea36b8b04788a0f2ed6cb5
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also adds fusion as a dependency introduced in
opentrack/opentrack@f24a58e
---
 pkgs/by-name/op/opentrack/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opentrack/package.nix b/pkgs/by-name/op/opentrack/package.nix
index f66c08ec2a67..4de60523bedb 100644
--- a/pkgs/by-name/op/opentrack/package.nix
+++ b/pkgs/by-name/op/opentrack/package.nix
@@ -22,13 +22,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "opentrack";
-  version = "2026.1.0-unstable-2026-01-03";
+  version = "2026.1.0-unstable-2026-01-24";
 
   src = fetchFromGitHub {
     owner = "opentrack";
     repo = "opentrack";
-    rev = "0779d3ce9da19d46919e909d0a1a252d67122db9";
-    hash = "sha256-n7XCNNXgfwU4q27Q7ss9tgc2Z/tmzcRxUP4chwpPN38=";
+    rev = "2d3ab7a61d2514ce51c9656908d33465a788763e";
+    hash = "sha256-+Xb3zlybQrrc1AiTdYXxDhuFNN7g7u7ryM7da2EJpaY=";
   };
 
   aruco = callPackage ./aruco.nix { };
@@ -40,6 +40,13 @@ stdenv.mkDerivation (finalAttrs: {
     meta.license = lib.licenses.free;
   };
 
+  fusion = fetchFromGitHub {
+    owner = "xioTechnologies";
+    repo = "Fusion";
+    tag = "v1.2.11";
+    hash = "sha256-9bqqP+6kfdRWIRnnP+R0lXSQs6OmZoNlbCjqiJeJjpk=";
+  };
+
   patches = [
     # calls `app.setDesktopFileName("opentrack");` - distros that don't wrap the binary apparently don't need this.
     ./desktop-filename.patch
@@ -69,6 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_AHRSFUSION" "${finalAttrs.fusion}")
     (lib.cmakeFeature "OPENTRACK_COMMIT" "opentrack-${finalAttrs.version}")
     (lib.cmakeBool "SDK_WINE" withWine)
     (lib.cmakeFeature "SDK_ARUCO_LIBPATH" "${finalAttrs.aruco}/lib/libaruco.a")
