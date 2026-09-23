From: "c2fc2f" <contact@c2fc2f.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] neo4j: add update script
Date: Wed, 23 Sep 2026 07:45:03 +0000
Message-ID: <566103.patch.cf164e2b68ed@nixpkgs.nixlore.dev>
In-Reply-To: <566103@nixpkgs.nixlore.dev>
References: <566103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566103/commits/cf164e2b68edb9b8c038f2f215a66f0bc8658259
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neo4j/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/neo4j/package.nix b/pkgs/by-name/ne/neo4j/package.nix
index 9e1a95b0bdfe..d0dcd3477414 100644
--- a/pkgs/by-name/ne/neo4j/package.nix
+++ b/pkgs/by-name/ne/neo4j/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchurl,
+  gitUpdater,
   nixosTests,
   makeWrapper,
   openjdk25,
@@ -52,7 +53,13 @@ stdenv.mkDerivation (finalAttrs: {
     $out/bin/neo4j-admin dbms set-initial-password neo4jadmin
   '';
 
-  passthru.tests.nixos = nixosTests.neo4j;
+  passthru = {
+    tests.nixos = nixosTests.neo4j;
+    updateScript = gitUpdater {
+      url = "https://github.com/neo4j/neo4j.git";
+      allowedVersions = "^[0-9]{4}\\.[0-9]{2}\\.[0-9]+$";
+    };
+  };
 
   meta = {
     description = "Highly scalable, robust (fully ACID) native graph database";
