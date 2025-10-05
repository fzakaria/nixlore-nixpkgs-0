From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qgit: refactor, cleanup
Date: Sun, 05 Oct 2025 17:43:43 +0000
Message-ID: <448913.patch.d36ea036bee6@nixpkgs.nixlore.dev>
In-Reply-To: <448913@nixpkgs.nixlore.dev>
References: <448913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448913/commits/d36ea036bee6d2ae01b55e0571c17b9f155e178e
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/qgit/default.nix       | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/version-management/qgit/default.nix b/pkgs/applications/version-management/qgit/default.nix
index 9955932b340a..cc946a3e78d1 100644
--- a/pkgs/applications/version-management/qgit/default.nix
+++ b/pkgs/applications/version-management/qgit/default.nix
@@ -8,36 +8,36 @@
   wrapQtAppsHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "qgit";
   version = "2.12";
 
   src = fetchFromGitHub {
     owner = "tibirna";
     repo = "qgit";
-    rev = "qgit-${version}";
+    rev = "qgit-${finalAttrs.version}";
     hash = "sha256-q81nY9D/8riMTFP8gDRbY2PjVo+NwRu/XEN1Yn0P/pk=";
   };
 
-  buildInputs = [
-    qtbase
-    qt5compat
-  ];
-
   nativeBuildInputs = [
     cmake
     wrapQtAppsHook
   ];
 
-  meta = with lib; {
-    license = licenses.gpl2Only;
+  buildInputs = [
+    qtbase
+    qt5compat
+  ];
+
+  meta = {
+    license = lib.licenses.gpl2Only;
     homepage = "https://github.com/tibirna/qgit";
     description = "Graphical front-end to Git";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       peterhoeg
       markuskowa
     ];
     inherit (qtbase.meta) platforms;
     mainProgram = "qgit";
   };
-}
+})
