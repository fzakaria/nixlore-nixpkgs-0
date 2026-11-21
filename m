From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] libsepol, libselinux: fix pkgConfigModules, add testMetaPkgConfig
Date: Sat, 21 Nov 2026 16:25:56 +0000
Message-ID: <591376.patch.c72387329e07@nixpkgs.nixlore.dev>
In-Reply-To: <591376@nixpkgs.nixlore.dev>
References: <591376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591376/commits/c72387329e0719c4bb6db30159628e4f59d03fe3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libselinux/package.nix | 13 +++++++++----
 pkgs/by-name/li/libsepol/package.nix   |  8 ++++++--
 2 files changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libselinux/package.nix b/pkgs/by-name/li/libselinux/package.nix
index abcce5514c98..093d9f78e619 100644
--- a/pkgs/by-name/li/libselinux/package.nix
+++ b/pkgs/by-name/li/libselinux/package.nix
@@ -11,6 +11,7 @@
   python3Packages ? null,
   fts,
   gitUpdater,
+  testers,
 }:
 
 assert enablePython -> swig != null && python3 != null && !stdenv.hostPlatform.isStatic;
@@ -120,13 +121,17 @@ stdenv.mkDerivation (finalAttrs: {
     popd
   '';
 
-  passthru.updateScript = gitUpdater {
-    url = "https://github.com/SELinuxProject/selinux";
-    # Skips release candidates and the date tags of old releases
-    allowedVersions = "^[0-9]+\\.[0-9]+(\\.[0-9]+)?$";
+  passthru = {
+    updateScript = gitUpdater {
+      url = "https://github.com/SELinuxProject/selinux";
+      # Skips release candidates and the date tags of old releases
+      allowedVersions = "^[0-9]+\\.[0-9]+(\\.[0-9]+)?$";
+    };
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
   meta = removeAttrs libsepol.meta [ "outputsToInstall" ] // {
     description = "SELinux core library";
+    pkgConfigModules = [ "libselinux" ];
   };
 })
diff --git a/pkgs/by-name/li/libsepol/package.nix b/pkgs/by-name/li/libsepol/package.nix
index 318c1a49f685..bc1544bb4ea7 100644
--- a/pkgs/by-name/li/libsepol/package.nix
+++ b/pkgs/by-name/li/libsepol/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   flex,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -48,7 +49,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  passthru = { inherit (finalAttrs) se_url; };
+  passthru = {
+    inherit (finalAttrs) se_url;
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
 
   meta = {
     description = "SELinux binary policy manipulation library";
@@ -61,6 +65,6 @@ stdenv.mkDerivation (finalAttrs: {
       naxdy
     ];
     license = lib.licenses.gpl2Plus;
-    pkgConfigModules = [ "libselinux" ];
+    pkgConfigModules = [ "libsepol" ];
   };
 })
