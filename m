From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libical: add pkgConfigModules/cmakeConfigModules and tests
Date: Fri, 04 Dec 2026 15:12:10 +0000
Message-ID: <597537.patch.ecdea02925be@nixpkgs.nixlore.dev>
In-Reply-To: <597537@nixpkgs.nixlore.dev>
References: <597537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597537/commits/ecdea02925be71b77a0f11d3c50ac6f29e472d03
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libical/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/li/libical/package.nix b/pkgs/by-name/li/libical/package.nix
index 785f90a98d6e..d625f2eb7267 100644
--- a/pkgs/by-name/li/libical/package.nix
+++ b/pkgs/by-name/li/libical/package.nix
@@ -20,6 +20,7 @@
   buildPackages,
   gobject-introspection,
   vala,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -121,6 +122,15 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstallCheck
   '';
 
+  passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
   __structuredAttrs = true;
 
   meta = {
@@ -129,5 +139,12 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/libical/libical/raw/v${finalAttrs.version}/ReleaseNotes.txt";
     license = lib.licenses.mpl20;
     platforms = lib.platforms.unix;
+    pkgConfigModules = [
+      "libical"
+      "libical-glib"
+    ];
+    cmakeConfigModules = [
+      "LibIcal"
+    ];
   };
 })
