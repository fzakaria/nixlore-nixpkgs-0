From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] at-spi2-core: add pkgConfigModules and testMetaPkgConfig
Date: Fri, 20 Nov 2026 13:51:07 +0000
Message-ID: <590868.patch.1283799b38b6@nixpkgs.nixlore.dev>
In-Reply-To: <590868@nixpkgs.nixlore.dev>
References: <590868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590868/commits/1283799b38b6be67e0566013ebeb6d5be4d7aa8f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/at-spi2-core/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/at/at-spi2-core/package.nix b/pkgs/by-name/at/at-spi2-core/package.nix
index 4896a4326239..c6f619a032a2 100644
--- a/pkgs/by-name/at/at-spi2-core/package.nix
+++ b/pkgs/by-name/at/at-spi2-core/package.nix
@@ -26,6 +26,7 @@
   gnome,
   systemdLibs,
   systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -108,6 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
       packageName = "at-spi2-core";
       versionPolicy = "odd-unstable";
     };
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
   postFixup = ''
@@ -132,5 +134,10 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl21Plus;
     teams = [ lib.teams.gnome ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [
+      "atk"
+      "atk-bridge-2.0"
+      "atspi-2"
+    ];
   };
 })
