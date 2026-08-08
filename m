From: "JesusMtnez" <jesusmartinez93@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mill: fix updateScript to skip pre-release versions
Date: Sat, 08 Aug 2026 13:48:44 +0000
Message-ID: <550489.patch.b62e33c1b09b@nixpkgs.nixlore.dev>
In-Reply-To: <550489@nixpkgs.nixlore.dev>
References: <550489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550489/commits/b62e33c1b09b355984b1d8a9c86d520a8af2b490
X-GitHub-Login: JesusMtnez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maven's <release>/<latest> fields in maven-metadata.xml just reflect
whatever was published most recently, which for mill includes
milestone builds (-M1, -M2, ...) and per-commit dev builds
(-N-<sha>). This caused the updateScript to pick those up instead of
the latest stable release.

Filter the full <version> list down to plain X.Y.Z semver strings and
pick the highest via `sort -V` instead.
---
 pkgs/by-name/mi/mill/package.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mill/package.nix b/pkgs/by-name/mi/mill/package.nix
index 5288b8036f5f..04cecf85420c 100644
--- a/pkgs/by-name/mi/mill/package.nix
+++ b/pkgs/by-name/mi/mill/package.nix
@@ -8,8 +8,10 @@
   zlib,
   writeScript,
   stdenv,
+  coreutils,
   curl,
-  libxml2,
+  gnugrep,
+  gnused,
   common-updater-scripts,
 }:
 
@@ -68,13 +70,24 @@ stdenvNoCC.mkDerivation rec {
     set -eu -o pipefail
     PATH=${
       lib.makeBinPath [
+        coreutils
         curl
-        libxml2 # xmllint
+        gnugrep
+        gnused
         common-updater-scripts
       ]
     }:$PATH
     metadataUrl="https://repo1.maven.org/maven2/com/lihaoyi/mill-dist/maven-metadata.xml"
-    latestVersion="$(curl -sS $metadataUrl | xmllint --xpath '/metadata/versioning/release/text()' -)"
+    # Maven's <release>/<latest> just reflect whatever was published most recently, which
+    # for mill includes milestone (-M1, -M2, ...) and per-commit dev builds (-N-<sha>).
+    # Filter the full <version> list down to plain X.Y.Z semver and take the highest.
+    latestVersion="$(
+      curl -sS $metadataUrl \
+        | grep -oE '<version>[0-9]+\.[0-9]+\.[0-9]+</version>' \
+        | sed -E 's#</?version>##g' \
+        | sort -V \
+        | tail -n1
+    )"
 
     ${lib.strings.concatStrings (
       builtins.map (
