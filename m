From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] filterpath: 1.0.3 -> 1.0.4
Date: Sat, 03 Jan 2026 02:27:10 +0000
Message-ID: <476477.patch.4471c23f532f@nixpkgs.nixlore.dev>
In-Reply-To: <476477@nixpkgs.nixlore.dev>
References: <476477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476477/commits/4471c23f532f72b62c041316d0f47d04bb73c21e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a
---
 pkgs/by-name/fi/filterpath/package.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/fi/filterpath/package.nix b/pkgs/by-name/fi/filterpath/package.nix
index 4e02cebf9c56..291604b5eb81 100644
--- a/pkgs/by-name/fi/filterpath/package.nix
+++ b/pkgs/by-name/fi/filterpath/package.nix
@@ -5,13 +5,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   name = "filterpath";
-  version = "1.0.3";
+  version = "1.0.4";
 
   src = fetchFromGitHub {
     owner = "Sigmanificient";
     repo = "filterpath";
     tag = finalAttrs.version;
-    hash = "sha256-GW8f3o7D5ddHQ8WZvds6rcsKPmlTSr/w4k2mU7oR6aM=";
+    hash = "sha256-FOewYznmWOWH2TyNySVoa+spvH4QlXnjlko+/zFiNik=";
   };
 
   makeFlags = [
@@ -20,13 +20,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   doCheck = true;
-  checkPhase = ''
-    runHook preCheck
-
-    echo "[`pwd`]" | ./filterpath | grep "`pwd`"
-
-    runHook postCheck
-  '';
 
   meta = {
     homepage = "https://github.com/Sigmanificient/filterpath";
@@ -34,6 +27,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ sigmanificient ];
     mainProgram = "filterpath";
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 })
