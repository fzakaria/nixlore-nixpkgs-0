From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] denemo: 2.6.43 -> 2.6.49
Date: Fri, 10 Apr 2026 09:23:43 +0000
Message-ID: <508568.patch.fc403f81c3b3@nixpkgs.nixlore.dev>
In-Reply-To: <508568@nixpkgs.nixlore.dev>
References: <508568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508568/commits/fc403f81c3b3d12819bf59ad2a1d1fbd16440c57
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/denemo/package.nix | 35 +++++++++++++++++++++++++-----
 1 file changed, 30 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/de/denemo/package.nix b/pkgs/by-name/de/denemo/package.nix
index 2dc1d61a776f..80f7970597a5 100644
--- a/pkgs/by-name/de/denemo/package.nix
+++ b/pkgs/by-name/de/denemo/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchgit,
+  fetchDebianPatch,
   pkg-config,
   libjack2,
   gettext,
@@ -26,14 +27,14 @@
   wrapGAppsHook3,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "denemo";
-  version = "2.6.43";
+  version = "2.6.49";
 
   src = fetchgit {
     url = "https://git.savannah.gnu.org/git/denemo.git";
-    rev = "b04ead1d3efeee036357cf36898b838a96ec5332";
-    hash = "sha256-XMFbPk70JqUHWBPEK8rjr70iMs49RNyaaCUGnYlLf2E=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TUdaGOChqwK3fAmdaP9Lg2FGrEWF0yjwqsRXK7h/83Y=";
   };
 
   buildInputs = [
@@ -58,6 +59,30 @@ stdenv.mkDerivation {
   # error by default in GCC 14
   env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
 
+  patches = [
+    (fetchDebianPatch {
+      pname = "denemo";
+      version = "2.6.49";
+      debianRevision = "0.2";
+      patch = "0002-Prevent-incompatible-pointer-types.patch";
+      hash = "sha256-l1eXjQieH5ySqwaTJAE8lUq/FsB//cl02Wgt0TRQBMo=";
+    })
+    (fetchDebianPatch {
+      pname = "denemo";
+      version = "2.6.49";
+      debianRevision = "0.2";
+      patch = "0013-Fix-FTBFS-with-GCC-14.patch";
+      hash = "sha256-H3hRmAPazYRkwQI97vNR9kpV0lYpIiAXyMfrnJl+lNo=";
+    })
+    (fetchDebianPatch {
+      pname = "denemo";
+      version = "2.6.49";
+      debianRevision = "0.2";
+      patch = "0014-Fix-FTBFS-with-GCC-15.patch";
+      hash = "sha256-UG/YZWp+twJdvqiXR4NfB3knm04lAyICh5/LHN2pm54=";
+    })
+  ];
+
   preFixup = ''
     gappsWrapperArgs+=(
       --prefix PATH : "${lilypond}/bin"
@@ -80,4 +105,4 @@ stdenv.mkDerivation {
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.olynch ];
   };
-}
+})
