From: "Jason Yundt" <jason@jasonyundt.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ecwolf: 1.4.1 -> 1.4.2
Date: Mon, 08 Dec 2025 11:44:17 +0000
Message-ID: <468952.patch.66323d7c59d5@nixpkgs.nixlore.dev>
In-Reply-To: <468952@nixpkgs.nixlore.dev>
References: <468952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468952/commits/66323d7c59d5ad48338461724eabcb10b78385c1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: <https://maniacsvault.net/entry93>

(cherry picked from commit 2f530fd78ee5a89ba0ceabff4fb3e4971788603b)
---
 pkgs/by-name/ec/ecwolf/package.nix | 27 +++++++--------------------
 1 file changed, 7 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/ec/ecwolf/package.nix b/pkgs/by-name/ec/ecwolf/package.nix
index 1d899af79e91..c0c3b991d4cc 100644
--- a/pkgs/by-name/ec/ecwolf/package.nix
+++ b/pkgs/by-name/ec/ecwolf/package.nix
@@ -20,24 +20,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ecwolf";
-  version = "1.4.1";
+  version = "1.4.2";
 
   src = fetchFromBitbucket {
     owner = "ecwolf";
     repo = "ecwolf";
     rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-V2pSP8i20zB50WtUMujzij+ISSupdQQ/oCYYrOaTU1g=";
+    hash = "sha256-T5K6B2fWMKMLB/662p/YLEv0Od9n0vUakznyoOnr0kI=";
   };
 
-  patches = [
-    # Fixes build with gcc >= 14. Shouldn't be needed for ecwolf versions > 1.4.1.
-    (fetchpatch {
-      name = "tmemory.h-const-correctness.patch";
-      url = "https://bitbucket.org/ecwolf/ecwolf/commits/400aaf96a36a14ab8eab18a670ba6439046f3bb0/raw";
-      hash = "sha256-2YwHEctBPyprs0DVsazimGEgmiCba24zh2dFfw9tOnU=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -57,15 +48,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   # ECWolf installs its binary to the games/ directory, but Nix only adds bin/
   # directories to the PATH.
-  postInstall =
-    lib.optionalString stdenv.hostPlatform.isLinux ''
-      mv "$out/games" "$out/bin"
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      mkdir -p $out/{Applications,bin}
-      cp -R ecwolf.app $out/Applications
-      makeWrapper $out/{Applications/ecwolf.app/Contents/MacOS,bin}/ecwolf
-    '';
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/{Applications,bin}
+    cp -R ecwolf.app $out/Applications
+    makeWrapper $out/{Applications/ecwolf.app/Contents/MacOS,bin}/ecwolf
+  '';
 
   passthru.updateScript =
     let
