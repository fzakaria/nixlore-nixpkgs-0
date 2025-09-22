From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] xidel: Correct pre/postBuild phase hooks
Date: Mon, 22 Sep 2025 20:44:47 +0000
Message-ID: <445328.patch.330a45d7e2a3@nixpkgs.nixlore.dev>
In-Reply-To: <445328@nixpkgs.nixlore.dev>
References: <445328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445328/commits/330a45d7e2a352c1297fb8650520fabcb0a79347
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xi/xidel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xi/xidel/package.nix b/pkgs/by-name/xi/xidel/package.nix
index 0566fe68b5d8..6c1800e0af6e 100644
--- a/pkgs/by-name/xi/xidel/package.nix
+++ b/pkgs/by-name/xi/xidel/package.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation {
       tests/zorbajsoniq/download.sh
   '';
 
-  preBuildPhase = ''
+  preBuild = ''
     mkdir -p import/{flre,synapse,pasdblstrutils} rcmdline internettools
     cp -R ${flreSrc}/. import/flre
     cp -R ${pasdblstrutilsSrc}/. import/pasdblstrutils
@@ -80,9 +80,9 @@ stdenv.mkDerivation {
   '';
 
   buildPhase = ''
-    runHook preBuildPhase
+    runHook preBuild
     ./build.sh
-    runHook postBuildPhase
+    runHook postBuild
   '';
 
   installPhase = ''
