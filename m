From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnl: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 07:06:27 +0000
Message-ID: <595425.patch.3dee4fb676b1@nixpkgs.nixlore.dev>
In-Reply-To: <595425@nixpkgs.nixlore.dev>
References: <595425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595425/commits/3dee4fb676b1867ad3fe3288c46ff45b12187073
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/libnl/package.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libnl/package.nix b/pkgs/by-name/li/libnl/package.nix
index 7d010499a298..e0f9650e0148 100644
--- a/pkgs/by-name/li/libnl/package.nix
+++ b/pkgs/by-name/li/libnl/package.nix
@@ -17,6 +17,7 @@
   asciidoc,
   source-highlight,
   python3Packages,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -26,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     repo = "libnl";
     owner = "thom311";
-    rev = "libnl${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
+    tag = "libnl${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
     hash = "sha256-K77WamOf+/3PNXe/hI+OYg0EBgBqvDfNDamXYXcK7P8=";
   };
 
@@ -41,6 +42,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   configureFlags = [ (lib.enableFeature enableDocs "doc") ];
 
   nativeBuildInputs = [
@@ -84,6 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit pythonSupport;
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
   meta = {
@@ -92,6 +97,15 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl21;
     maintainers = with lib.maintainers; [ fpletz ];
     platforms = lib.platforms.linux;
+    pkgConfigModules = [
+      "libnl-3.0"
+      "libnl-cli-3.0"
+      "libnl-genl-3.0"
+      "libnl-idiag-3.0"
+      "libnl-nf-3.0"
+      "libnl-route-3.0"
+      "libnl-xfrm-3.0"
+    ];
     identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "libnl_project" finalAttrs.version;
   };
 })
