From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchdocker: enable strictDeps, enable structuredAttrs, use stdenvNoCC
Date: Fri, 14 Aug 2026 20:30:36 +0000
Message-ID: <552766.patch.32d78c2329de@nixpkgs.nixlore.dev>
In-Reply-To: <552766@nixpkgs.nixlore.dev>
References: <552766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552766/commits/32d78c2329deeaea3a510d7508d5bf335e7f5f33
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchdocker/default.nix         | 10 +++++++---
 pkgs/build-support/fetchdocker/generic-fetcher.nix |  9 ++++++---
 2 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/fetchdocker/default.nix b/pkgs/build-support/fetchdocker/default.nix
index d851f982086d..4956f086c615 100644
--- a/pkgs/build-support/fetchdocker/default.nix
+++ b/pkgs/build-support/fetchdocker/default.nix
@@ -1,5 +1,5 @@
 {
-  stdenv,
+  stdenvNoCC,
   lib,
   coreutils,
   bash,
@@ -56,9 +56,13 @@ let
     lib.concatStringsSep "\n" ((lib.unique imageLayers) ++ [ imageConfig ])
   );
 in
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   builder = ./fetchdocker-builder.sh;
-  buildInputs = [ coreutils ];
+  nativeBuildInputs = [ coreutils ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
   preferLocalBuild = true;
 
   inherit
diff --git a/pkgs/build-support/fetchdocker/generic-fetcher.nix b/pkgs/build-support/fetchdocker/generic-fetcher.nix
index 9d435231934e..92a2ca2b66db 100644
--- a/pkgs/build-support/fetchdocker/generic-fetcher.nix
+++ b/pkgs/build-support/fetchdocker/generic-fetcher.nix
@@ -1,5 +1,5 @@
 {
-  stdenv,
+  stdenvNoCC,
   lib,
   haskellPackages,
   writeText,
@@ -40,7 +40,7 @@ assert (if layerDigest != "" then !lib.hasPrefix "sha256:" layerDigest else true
 let
   layerDigestFlag = lib.optionalString (layerDigest != "") "--layer ${layerDigest}";
 in
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   inherit name;
   builder = writeText "${fetcher}-builder.sh" ''
     echo "${fetcher} exporting to $out"
@@ -86,7 +86,10 @@ stdenv.mkDerivation {
       "${tag}"
   '';
 
-  buildInputs = [ haskellPackages.hocker ];
+  nativeBuildInputs = [ haskellPackages.hocker ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   outputHashAlgo = "sha256";
   outputHashMode = "flat";
