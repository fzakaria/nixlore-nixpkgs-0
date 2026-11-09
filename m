From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] prusa-slicer: use cmake functions
Date: Mon, 09 Nov 2026 14:42:03 +0000
Message-ID: <585506.patch.af6a3e76e4a8@nixpkgs.nixlore.dev>
In-Reply-To: <585506@nixpkgs.nixlore.dev>
References: <585506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585506/commits/af6a3e76e4a8378e2812c19f2756a8717595364c
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prusa-slicer/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pr/prusa-slicer/package.nix b/pkgs/by-name/pr/prusa-slicer/package.nix
index d9af072415a8..74ec6e2635ad 100644
--- a/pkgs/by-name/pr/prusa-slicer/package.nix
+++ b/pkgs/by-name/pr/prusa-slicer/package.nix
@@ -205,13 +205,13 @@ clangStdenv.mkDerivation (finalAttrs: {
   '';
 
   cmakeFlags = [
-    "-DSLIC3R_STATIC=0"
-    "-DSLIC3R_FHS=1"
-    "-DSLIC3R_GTK=3"
-    "-DCMAKE_CXX_FLAGS=-DBOOST_LOG_DYN_LINK"
+    (lib.cmakeFeature "SLIC3R_STATIC" "0")
+    (lib.cmakeFeature "SLIC3R_FHS" "1")
+    (lib.cmakeFeature "SLIC3R_GTK" "3")
+    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-DBOOST_LOG_DYN_LINK")
     # there is many different min versions set across different
     # Find*.cmake files, substituting them all is not viable
-    "-DCMAKE_POLICY_VERSION_MINIMUM=3.10"
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")
   ];
 
   postInstall = ''
