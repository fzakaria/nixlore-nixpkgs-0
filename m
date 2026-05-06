From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/38] fetchdocker: make static credentials file configurable
Date: Wed, 06 May 2026 22:22:46 +0000
Message-ID: <517462.patch.9de96cff817a@nixpkgs.nixlore.dev>
In-Reply-To: <517462@nixpkgs.nixlore.dev>
References: <517462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517462/commits/9de96cff817a8fb1961c965356f29aef9afaaab9
X-GitHub-Login: riz0id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchdocker/fetchDockerConfig.nix | 11 ++++-------
 pkgs/build-support/fetchdocker/fetchDockerLayer.nix  | 11 ++++-------
 pkgs/build-support/fetchdocker/generic-fetcher.nix   | 10 ++++++----
 3 files changed, 14 insertions(+), 18 deletions(-)

diff --git a/pkgs/build-support/fetchdocker/fetchDockerConfig.nix b/pkgs/build-support/fetchdocker/fetchDockerConfig.nix
index 6ff226893ff7..efeecc27be68 100644
--- a/pkgs/build-support/fetchdocker/fetchDockerConfig.nix
+++ b/pkgs/build-support/fetchdocker/fetchDockerConfig.nix
@@ -1,12 +1,9 @@
-pkgargs@{
-  stdenv,
-  lib,
-  haskellPackages,
-  writeText,
-  gawk,
+{
+  callPackage,
+  staticCredentialsFile ? "/etc/nix-docker-credentials.txt",
 }:
 let
-  generic-fetcher = import ./generic-fetcher.nix pkgargs;
+  generic-fetcher = callPackage ./generic-fetcher.nix { inherit staticCredentialsFile; };
 in
 
 args@{
diff --git a/pkgs/build-support/fetchdocker/fetchDockerLayer.nix b/pkgs/build-support/fetchdocker/fetchDockerLayer.nix
index 87f8f6061f75..404b4384ef80 100644
--- a/pkgs/build-support/fetchdocker/fetchDockerLayer.nix
+++ b/pkgs/build-support/fetchdocker/fetchDockerLayer.nix
@@ -1,12 +1,9 @@
-pkgargs@{
-  stdenv,
-  lib,
-  haskellPackages,
-  writeText,
-  gawk,
+{
+  callPackage,
+  staticCredentialsFile ? "/etc/nix-docker-credentials.txt",
 }:
 let
-  generic-fetcher = import ./generic-fetcher.nix pkgargs;
+  generic-fetcher = callPackage ./generic-fetcher.nix { inherit staticCredentialsFile; };
 in
 
 args@{ layerDigest, ... }:
diff --git a/pkgs/build-support/fetchdocker/generic-fetcher.nix b/pkgs/build-support/fetchdocker/generic-fetcher.nix
index 1bce5ee3819a..f0157f58dd72 100644
--- a/pkgs/build-support/fetchdocker/generic-fetcher.nix
+++ b/pkgs/build-support/fetchdocker/generic-fetcher.nix
@@ -4,6 +4,7 @@
   haskellPackages,
   writeText,
   gawk,
+  staticCredentialsFile,
 }:
 let
   awk = "${gawk}/bin/awk";
@@ -41,13 +42,14 @@ stdenv.mkDerivation {
 
     declare -A creds
 
+    ${lib.optionalString (staticCredentialsFile != null) ''
     # This is a hack for Hydra since we have no way of adding values
     # to the NIX_PATH for Hydra jobsets!!
-    staticCredentialsFile="/etc/nix-docker-credentials.txt"
-    if [ ! -f "$dockerCredentialsFile" -a -f "$staticCredentialsFile" ]; then
-      echo "credentials file not set, falling back on static credentials file at: $staticCredentialsFile"
-      dockerCredentialsFile=$staticCredentialsFile
+    if [ ! -f "$dockerCredentialsFile" -a -f "${staticCredentialsFile}" ]; then
+      echo "credentials file not set, falling back on static credentials file at: ${staticCredentialsFile}"
+      dockerCredentialsFile="${staticCredentialsFile}"
     fi
+    ''}
 
     if [ -f "$dockerCredentialsFile" ]; then
       echo "using credentials from $dockerCredentialsFile"
