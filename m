From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bonnmotion: point 404ing src at live url, modernize
Date: Sun, 21 Dec 2025 03:54:09 +0000
Message-ID: <472870.patch.db480cab0a35@nixpkgs.nixlore.dev>
In-Reply-To: <472870@nixpkgs.nixlore.dev>
References: <472870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472870/commits/db480cab0a35142ad0a9df5ceeea29d140778583
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bonnmotion/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bo/bonnmotion/package.nix b/pkgs/by-name/bo/bonnmotion/package.nix
index dfce23d8ecc5..2cfbbddfa2c3 100644
--- a/pkgs/by-name/bo/bonnmotion/package.nix
+++ b/pkgs/by-name/bo/bonnmotion/package.nix
@@ -7,12 +7,13 @@
   jre,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "bonnmotion";
   version = "3.0.1";
 
+  # also available at https://github.com/sys-uos/bonnmotion
   src = fetchzip {
-    url = "https://sys.cs.uos.de/bonnmotion/src/bonnmotion-${version}.zip";
+    url = "https://bonnmotion.sys.cs.uos.de/src/bonnmotion-${finalAttrs.version}.zip";
     sha256 = "16bjgr0hy6an892m5r3x9yq6rqrl11n91f9rambq5ik1cxjqarxw";
   };
 
@@ -50,7 +51,7 @@ stdenv.mkDerivation rec {
       for several network simulators, such as ns-2, ns-3, GloMoSim/QualNet,
       COOJA, MiXiM, and ONE.
     '';
-    homepage = "https://sys.cs.uos.de/bonnmotion/";
+    homepage = "https://bonnmotion.sys.cs.uos.de";
     sourceProvenance = with lib.sourceTypes; [
       fromSource
       binaryBytecode # source bundles dependency jars
@@ -58,4 +59,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ oxzi ];
   };
-}
+})
