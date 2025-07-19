From: "silmaril42" <31900904+silmaril42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/by-name/ja/jalbum/package.nix
Date: Sat, 19 Jul 2025 18:15:58 +0000
Message-ID: <426724.patch.dfbb69571204@nixpkgs.nixlore.dev>
In-Reply-To: <426724@nixpkgs.nixlore.dev>
References: <426724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426724/commits/dfbb695712043b67c8de0308fa8663098b6c3716
X-GitHub-Login: silmaril42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: thtrf <82712122+thtrf@users.noreply.github.com>
---
 pkgs/by-name/ja/jalbum/package.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ja/jalbum/package.nix b/pkgs/by-name/ja/jalbum/package.nix
index 47c1b6805e5c..217b52ff782d 100644
--- a/pkgs/by-name/ja/jalbum/package.nix
+++ b/pkgs/by-name/ja/jalbum/package.nix
@@ -62,14 +62,6 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = {
-    description = "Free Photo Gallery Software for Any Website";
-    homepage = "https://jalbum.net";
-    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ silmaril ];
-  };
-
   passthru.updateScript = lib.getExe (writeShellApplication {
     name = "update-jalbum";
     runtimeInputs = [
@@ -82,4 +74,14 @@ stdenv.mkDerivation rec {
       update-source-version jalbum "$LATEST_VERSION"
     '';
   });
+
+  meta = {
+    description = "Free Photo Gallery Software for Any Website";
+    homepage = "https://jalbum.net";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ silmaril ];
+    mainProgram = "jalbum";
+    platforms = lib.platforms.unix;
+    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+  };
 }
