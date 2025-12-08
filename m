From: "Eric Yen" <eric@ericyen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neo4j: 5.26.1 -> 2025.10.1
Date: Mon, 08 Dec 2025 23:45:08 +0000
Message-ID: <469122.patch.69bba9c0c0ee@nixpkgs.nixlore.dev>
In-Reply-To: <469122@nixpkgs.nixlore.dev>
References: <469122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469122/commits/69bba9c0c0eef278ae42d568b3340dcb7694d1e2
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neo4j/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ne/neo4j/package.nix b/pkgs/by-name/ne/neo4j/package.nix
index 6d70883fe9d6..275488067af1 100644
--- a/pkgs/by-name/ne/neo4j/package.nix
+++ b/pkgs/by-name/ne/neo4j/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   nixosTests,
   makeWrapper,
-  openjdk17,
+  openjdk21,
   which,
   gawk,
   bashNonInteractive,
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation rec {
   pname = "neo4j";
-  version = "5.26.1";
+  version = "2025.10.1";
 
   src = fetchurl {
     url = "https://neo4j.com/artifact.php?name=neo4j-community-${version}-unix.tar.gz";
-    hash = "sha256-RiCUpsUxUaMSz1a4ptNQ8rp99ffj0r4DPggt8RgSj7U=";
+    hash = "sha256-aa3hZeM0ehMt6mZk/Of9qG85GnrvsasA8hzpQOppLwk=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -35,12 +35,12 @@ stdenv.mkDerivation rec {
             "$out/bin/$NEO4J_SCRIPT" \
             --prefix PATH : "${
               lib.makeBinPath [
-                openjdk17
+                openjdk21
                 which
                 gawk
               ]
             }" \
-            --set JAVA_HOME "${openjdk17}"
+            --set JAVA_HOME "${openjdk21}"
     done
 
     patchShebangs $out/share/neo4j/bin/neo4j-admin
