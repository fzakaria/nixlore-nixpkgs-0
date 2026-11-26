From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] v4l-utils: add pkgConfigModules/testMetaPkgConfig
Date: Thu, 26 Nov 2026 10:31:09 +0000
Message-ID: <593542.patch.1846e95a3cd5@nixpkgs.nixlore.dev>
In-Reply-To: <593542@nixpkgs.nixlore.dev>
References: <593542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593542/commits/1846e95a3cd56d2527a7556019e4d645f87c2044
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v4/v4l-utils/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/v4/v4l-utils/package.nix b/pkgs/by-name/v4/v4l-utils/package.nix
index 7d655615c553..429aea00f9cf 100644
--- a/pkgs/by-name/v4/v4l-utils/package.nix
+++ b/pkgs/by-name/v4/v4l-utils/package.nix
@@ -25,6 +25,7 @@
   qt6Packages,
   linuxHeaders,
   buildPackages,
+  testers,
 }:
 
 # See libv4l in all-packages.nix for the libs only (overrides alsa, QT)
@@ -124,6 +125,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   doInstallCheck = true;
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   __structuredAttrs = true;
 
   meta = {
@@ -138,5 +141,12 @@ stdenv.mkDerivation (finalAttrs: {
       yarny
     ];
     platforms = lib.platforms.linux;
+    pkgConfigModules = [
+      "libv4l2"
+      "libdvbv5"
+      "libv4l1"
+      "libv4lconvert"
+      "libv4l2rds"
+    ];
   };
 })
