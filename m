From: "Cameron Brown" <me@cbrxyz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ballerina: 2201.10.3 -> 2201.13.4
Date: Sat, 23 May 2026 03:18:54 +0000
Message-ID: <523219.patch.a3ebf5d82c57@nixpkgs.nixlore.dev>
In-Reply-To: <523219@nixpkgs.nixlore.dev>
References: <523219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523219/commits/a3ebf5d82c57e81c6a7ca62b1e5c264107f93d49
X-GitHub-Login: cbrxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/ballerina/package.nix | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ba/ballerina/package.nix b/pkgs/by-name/ba/ballerina/package.nix
index 0e22e4e91589..f4f9bd8cdc79 100644
--- a/pkgs/by-name/ba/ballerina/package.nix
+++ b/pkgs/by-name/ba/ballerina/package.nix
@@ -2,16 +2,17 @@
   ballerina,
   lib,
   writeText,
+  writeScript,
   runCommand,
   makeWrapper,
   fetchzip,
   stdenv,
-  openjdk17_headless,
+  openjdk21_headless,
 }:
 let
-  version = "2201.10.3";
+  version = "2201.13.4";
   codeName = "swan-lake";
-  openjdk = openjdk17_headless;
+  openjdk = openjdk21_headless;
 in
 stdenv.mkDerivation {
   pname = "ballerina";
@@ -19,7 +20,7 @@ stdenv.mkDerivation {
 
   src = fetchzip {
     url = "https://dist.ballerina.io/downloads/${version}/ballerina-${version}-${codeName}.zip";
-    hash = "sha256-JVwxWRiOQaUZBkvxoLhKvktyQYnBtbCBZXZa6g6hoRQ=";
+    hash = "sha256-te7ZW9CISAg0ahkFBBWW2Q6pkB9jXGNBDHw6slX2V/E=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -48,12 +49,23 @@ stdenv.mkDerivation {
       [[ $result = "Hello, World!" ]]
     '';
 
+  passthru.updateScript = writeScript "update-ballerina" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p common-updater-scripts curl pcre2
+    set -euo pipefail
+
+    version="$(curl -s https://ballerina.io/downloads/ |
+      pcre2grep -o '(?<=swan-lake-)\d+(?:\.\d+)+(?=)')"
+
+    update-source-version "$UPDATE_NIX_ATTR_PATH" "$version"
+  '';
+
   meta = {
     description = "Open-source programming language for the cloud";
     mainProgram = "bal";
     license = lib.licenses.asl20;
     platforms = openjdk.meta.platforms;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ cbrxyz ];
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
   };
 }
