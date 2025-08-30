From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verbiste: 0.1.48 -> 0.1.49
Date: Sat, 30 Aug 2025 14:58:01 +0000
Message-ID: <438638.patch.9b620f96a7d0@nixpkgs.nixlore.dev>
In-Reply-To: <438638@nixpkgs.nixlore.dev>
References: <438638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438638/commits/9b620f96a7d080bc72d2e43e3bbb8fc2abb8b793
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/verbiste/package.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ve/verbiste/package.nix b/pkgs/by-name/ve/verbiste/package.nix
index 8a249adb1f2c..146951e744b9 100644
--- a/pkgs/by-name/ve/verbiste/package.nix
+++ b/pkgs/by-name/ve/verbiste/package.nix
@@ -7,14 +7,13 @@
   libxml2,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "verbiste";
-
-  version = "0.1.48";
+  version = "0.1.49";
 
   src = fetchurl {
-    url = "https://perso.b2b2c.ca/~sarrazip/dev/verbiste-${version}.tar.gz";
-    hash = "sha256-qp0OFpH4DInWjzraDI6+CeKh85JkbwVYHlJruIrGnBM=";
+    url = "http://sarrazip.com/dev/verbiste-${finalAttrs.version}.tar.gz";
+    hash = "sha256-SnVhM8DronsajiNtrlOuFzJWBbpIb+bLLrK+mWZoP6U=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -26,11 +25,11 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  meta = with lib; {
+  meta = {
     homepage = "http://sarrazip.com/dev/verbiste.html";
     description = "French and Italian verb conjugator";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ orivej ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ orivej ];
   };
-}
+})
