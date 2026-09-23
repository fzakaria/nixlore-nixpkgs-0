From: "c2fc2f" <contact@c2fc2f.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] neo4j: use openjdk 25 Java SE 21 will be drop in the future (cf. https://neo4j.com/release-notes/database/neo4j-2026-08-0/). Neo4J team "strongly encourage" migrating to Java SE 25
Date: Wed, 23 Sep 2026 07:45:02 +0000
Message-ID: <566103.patch.5151dcac82ba@nixpkgs.nixlore.dev>
In-Reply-To: <566103@nixpkgs.nixlore.dev>
References: <566103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566103/commits/5151dcac82ba2316a828199f5d6417cc7bc5e3f2
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neo4j/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/neo4j/package.nix b/pkgs/by-name/ne/neo4j/package.nix
index 596b9e2e7cb9..9e1a95b0bdfe 100644
--- a/pkgs/by-name/ne/neo4j/package.nix
+++ b/pkgs/by-name/ne/neo4j/package.nix
@@ -4,12 +4,14 @@
   fetchurl,
   nixosTests,
   makeWrapper,
-  openjdk21,
+  openjdk25,
   which,
   gawk,
   bashNonInteractive,
 }:
-
+let
+  java = openjdk25;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "neo4j";
   version = "2026.09.0";
@@ -35,12 +37,12 @@ stdenv.mkDerivation (finalAttrs: {
             "$out/bin/$NEO4J_SCRIPT" \
             --prefix PATH : "${
               lib.makeBinPath [
-                openjdk21
+                java
                 which
                 gawk
               ]
             }" \
-            --set JAVA_HOME "${openjdk21}"
+            --set JAVA_HOME "${java}"
     done
 
     patchShebangs $out/share/neo4j/bin/neo4j-admin
