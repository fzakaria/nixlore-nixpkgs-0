From: "Moritz Andrich" <moritz.rumpf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] quarkus: use jdk_headless instead of jdk
Date: Sat, 28 Nov 2026 09:08:52 +0000
Message-ID: <594512.patch.419f59634954@nixpkgs.nixlore.dev>
In-Reply-To: <594512@nixpkgs.nixlore.dev>
References: <594512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594512/commits/419f59634954c81de1ee974a3cb3caa79df345d4
X-GitHub-Login: MoritzR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a smaller dependency footprint. Quarkus is a cli application that
works with the headless version as well
---
 pkgs/by-name/qu/quarkus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quarkus/package.nix b/pkgs/by-name/qu/quarkus/package.nix
index a7e8c378acd8..dd122120bdd1 100644
--- a/pkgs/by-name/qu/quarkus/package.nix
+++ b/pkgs/by-name/qu/quarkus/package.nix
@@ -3,7 +3,7 @@
   stdenvNoCC,
   fetchurl,
   makeWrapper,
-  jdk,
+  jdk_headless,
   testers,
 }:
 
@@ -25,7 +25,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     mkdir -p $out/{lib,bin}
     cp ./lib/quarkus-cli-${finalAttrs.version}-runner.jar $out/lib
 
-    makeWrapper ${jdk}/bin/java $out/bin/quarkus \
+    makeWrapper ${jdk_headless}/bin/java $out/bin/quarkus \
           --add-flags "-classpath $out/lib/quarkus-cli-${finalAttrs.version}-runner.jar" \
           --add-flags "-Dapp.name=quarkus" \
           --add-flags "-Dapp-pid='\$\$'" \
