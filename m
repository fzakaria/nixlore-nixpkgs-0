From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt5.kdb: 3.2.0 -> 3.2.0-unstable-2025-10-17
Date: Tue, 28 Oct 2025 18:24:13 +0000
Message-ID: <456519.patch.f7362d3b32b8@nixpkgs.nixlore.dev>
In-Reply-To: <456519@nixpkgs.nixlore.dev>
References: <456519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456519/commits/f7362d3b32b80e9d53cebac4d494935d9a8ac813
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kdb/default.nix | 37 ++++++++--------------
 1 file changed, 13 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/libraries/kdb/default.nix b/pkgs/development/libraries/kdb/default.nix
index 8909caffcef7..e04804e60f84 100644
--- a/pkgs/development/libraries/kdb/default.nix
+++ b/pkgs/development/libraries/kdb/default.nix
@@ -1,8 +1,7 @@
 {
   mkDerivation,
   lib,
-  fetchurl,
-  fetchpatch,
+  fetchFromGitLab,
   extra-cmake-modules,
   qtbase,
   kcoreaddons,
@@ -13,28 +12,18 @@
   qttools,
 }:
 
-mkDerivation rec {
+mkDerivation {
   pname = "kdb";
-  version = "3.2.0";
+  version = "3.2.0-unstable-2025-10-17";
 
-  src = fetchurl {
-    url = "mirror://kde/stable/kdb/src/kdb-${version}.tar.xz";
-    sha256 = "0s909x34a56n3xwhqz27irl2gbzidax0685w2kf34f0liny872cg";
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "libraries";
+    repo = "kdb";
+    rev = "819f9f61d629ffd80990ae17ae6c8078721a142b";
+    hash = "sha256-XkpFFzTgLEjPxEzwinbGhHRTULQrhl5TdakJlQuI27A=";
   };
 
-  patches = [
-    # fix build with newer QT versions
-    (fetchpatch {
-      url = "https://github.com/KDE/kdb/commit/b36d74f13a1421437a725fb74502c993c359392a.patch";
-      sha256 = "sha256-ENMZTUZ3yCKUhHPMUcDe1cMY2GLBz0G3ZvMRyj8Hfrw=";
-    })
-    # fix build with newer posgresql versions
-    (fetchpatch {
-      url = "https://github.com/KDE/kdb/commit/40cdaea4d7824cc1b0d26e6ad2dcb61fa2077911.patch";
-      sha256 = "sha256-cZpX6L/NZX3vztnh0s2+v4J7kBcKgUdecY53LRp8CwM=";
-    })
-  ];
-
   nativeBuildInputs = [
     extra-cmake-modules
     qttools
@@ -50,11 +39,11 @@ mkDerivation rec {
 
   propagatedBuildInputs = [ qtbase ];
 
-  meta = with lib; {
+  meta = {
     description = "Database connectivity and creation framework for various database vendors";
     mainProgram = "kdb3_sqlite3_dump";
-    license = licenses.lgpl2;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ zraexy ];
+    license = lib.licenses.lgpl2;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ zraexy ];
   };
 }
