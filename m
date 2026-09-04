From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pdfding: 1.13.0 -> 1.14.0
Date: Fri, 04 Sep 2026 11:08:48 +0000
Message-ID: <559860.patch.ea14b9258250@nixpkgs.nixlore.dev>
In-Reply-To: <559860@nixpkgs.nixlore.dev>
References: <559860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559860/commits/ea14b92582507bd9ff301ed12b0af6ae79153461
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://codeberg.org/mrmn/PdfDing/compare/v1.13.0...v1.14.0
Changelog: https://codeberg.org/mrmn/PdfDing/releases/tag/v1.14.0
Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/pd/pdfding/frontend.nix |  6 +++---
 pkgs/by-name/pd/pdfding/package.nix  | 16 ++++++++--------
 pkgs/by-name/pd/pdfding/update.sh    |  4 ++--
 3 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/pd/pdfding/frontend.nix b/pkgs/by-name/pd/pdfding/frontend.nix
index f8ee7827db89..768626d08162 100644
--- a/pkgs/by-name/pd/pdfding/frontend.nix
+++ b/pkgs/by-name/pd/pdfding/frontend.nix
@@ -9,9 +9,9 @@
 }:
 let
   pdfjsVersion = "6.1.200"; # see update script
-  pdfjsHash = "sha256-8hByPf4BXTXakRxomXtknthlCLcjG/pCLVnjMxqrROI=";
+  pdfjsHash = "sha256-IylR6X6qmyP7jvT12AerDd2UD0nqqOWljfT8wgKoFsg=";
   pdfjs = fetchzip {
-    url = "https://github.com/mozilla/pdf.js/releases/download/v${pdfjsVersion}/pdfjs-${pdfjsVersion}-dist.zip";
+    url = "https://github.com/mozilla/pdf.js/releases/download/v${pdfjsVersion}/pdfjs-${pdfjsVersion}-legacy-dist.zip";
     hash = pdfjsHash;
     stripRoot = false;
     postFetch = ''
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
     name = "pdfding-${finalAttrs.version}-npm-deps";
-    hash = "sha256-4mnw9sLQBZCBqmTKkjNHx03pgmvQ4CuDg3NOke4vMHs=";
+    hash = "sha256-1Yf6jEKB9a1nRAmeHj7hhnDlMPzKCz3ufp0thgGnGtQ=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/pd/pdfding/package.nix b/pkgs/by-name/pd/pdfding/package.nix
index 6a84ff859180..a13cfc574b29 100644
--- a/pkgs/by-name/pd/pdfding/package.nix
+++ b/pkgs/by-name/pd/pdfding/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   callPackage,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   makeWrapper,
   nixosTests,
 
@@ -12,12 +12,12 @@ let
 in
 python.pkgs.buildPythonPackage (finalAttrs: {
   pname = "pdfding";
-  version = "1.13.0";
-  src = fetchFromGitHub {
-    owner = "mrmn2";
+  version = "1.14.0";
+  src = fetchFromCodeberg {
+    owner = "mrmn";
     repo = "PdfDing";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-HMoCmPlT40o6oitUw/X582dXie/5iglpnXQs4VEbp1g=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-yxDN6aFYRdrpDV7AdKeam1ZUcs5GTXU1fLaOHB7Mx8c=";
   };
   pyproject = true;
 
@@ -189,9 +189,9 @@ python.pkgs.buildPythonPackage (finalAttrs: {
   };
 
   meta = {
-    changelog = "https://github.com/mrmn2/PdfDing/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    changelog = "https://codeberg.org/mrmn/PdfDing/src/commit/${finalAttrs.src.rev}/CHANGELOG.md";
     description = "Selfhosted PDF manager, viewer and editor offering a seamless user experience on multiple devices";
-    downloadPage = "https://github.com/mrmn2/PdfDing";
+    downloadPage = "https://codeberg.org/mrmn/PdfDing";
     homepage = "https://pdfding.com";
     license = lib.licenses.agpl3Only;
     mainProgram = "pdfding-manage";
diff --git a/pkgs/by-name/pd/pdfding/update.sh b/pkgs/by-name/pd/pdfding/update.sh
index debf815b4e70..0a34460f6dae 100755
--- a/pkgs/by-name/pd/pdfding/update.sh
+++ b/pkgs/by-name/pd/pdfding/update.sh
@@ -4,7 +4,7 @@
 set -x
 set -eou pipefail
 
-version=$(curl ${GITHUB_TOKEN:+ -H "Authorization: Bearer $GITHUB_TOKEN"} -sL https://api.github.com/repos/mrmn2/PdfDing/releases/latest | jq -r '.tag_name')
+version=$(curl -sL https://codeberg.org/api/v1/repos/mrmn/PdfDing/releases/latest | jq -r '.tag_name')
 
 if [[ "v${UPDATE_NIX_OLD_VERSION:-}" == "$version" ]]; then
   echo "Already up-to-date, version: $version"
@@ -37,7 +37,7 @@ new_npm_hash="$(prefetch-npm-deps ./package-lock.json)"
 sed -i "s|$prev_npm_hash|$new_npm_hash|g" "$PACKAGE_DIR/frontend.nix"
 
 # pdfjs version
-pdfjs_version="$(grep 'PDFJS_VERSION=' "$src/Dockerfile" | cut -d'=' -f2)"
+pdfjs_version="$(jq -r .config.pdfjs_version package.json)"
 
 sed -i "s|pdfjsVersion = .*;|pdfjsVersion = \"$pdfjs_version\";|" "$PACKAGE_DIR/frontend.nix"
 
