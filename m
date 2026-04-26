From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lilex: remove unpackPhase with sourceRoot
Date: Sun, 26 Apr 2026 04:49:58 +0000
Message-ID: <513590.patch.c83b46d1fa16@nixpkgs.nixlore.dev>
In-Reply-To: <513590@nixpkgs.nixlore.dev>
References: <513590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513590/commits/c83b46d1fa162d9bdfab8b0e6f5ac0e4eb49c840
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lilex/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/lilex/package.nix b/pkgs/by-name/li/lilex/package.nix
index db6a881315f7..45532c0eef9a 100644
--- a/pkgs/by-name/li/lilex/package.nix
+++ b/pkgs/by-name/li/lilex/package.nix
@@ -14,6 +14,8 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-NDEO20unSfdy1CuI4+7EpjGFJ+dc7qqWz8VW7jU2b7w=";
   };
 
+  sourceRoot = ".";
+
   outputs = [
     "out"
     "webfont"
@@ -24,12 +26,6 @@ stdenvNoCC.mkDerivation rec {
     unzip
   ];
 
-  unpackPhase = ''
-    runHook preUnpack
-    unzip $src
-    runHook postUnpack
-  '';
-
   meta = {
     description = "Open source programming font";
     homepage = "https://github.com/mishamyrt/Lilex";
