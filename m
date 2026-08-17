From: "Adam Thompson-Sharpe" <adamthompsonsharpe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] umple: make update script compatible with nixpkgs-update
Date: Mon, 17 Aug 2026 23:17:59 +0000
Message-ID: <553747.patch.14c7ad6b248e@nixpkgs.nixlore.dev>
In-Reply-To: <553747@nixpkgs.nixlore.dev>
References: <553747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553747/commits/14c7ad6b248e901a645a7c0612399b76e120b75f
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, nixpkgs-update seems to check for the old version in the
`package.nix` file with a substring like `x.y.z"`, which fails. This
changes the package to directly include the version in the Nix file.

This is arguably a bug with nixpkgs-update (it would probably make sense
to check _all_ affected files for the old version), but this is the
simplest fix.

Logs: https://nixpkgs-update-logs.nix-community.org/umple/2026-08-16.log
---
 pkgs/by-name/um/umple/package.nix |  6 +++---
 pkgs/by-name/um/umple/update.sh   | 12 ++++++------
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/um/umple/package.nix b/pkgs/by-name/um/umple/package.nix
index fcd3d706f3e1..37f557c82c01 100644
--- a/pkgs/by-name/um/umple/package.nix
+++ b/pkgs/by-name/um/umple/package.nix
@@ -12,7 +12,7 @@
 }:
 let
   versions = lib.importJSON ./versions.json;
-  inherit (versions.umple) version longVersion;
+  inherit (versions.umple) longVersion;
 
   # Required for bootstrapping
   umpleJar = fetchurl versions.umpleJar;
@@ -28,12 +28,12 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "umple";
-  inherit version;
+  version = "1.37.0";
 
   src = fetchFromGitHub {
     owner = "umple";
     repo = "umple";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-BPy1L3bzvKoywM0srv36SXVe8psaY/m0bljy30z5dr8=";
   };
 
diff --git a/pkgs/by-name/um/umple/update.sh b/pkgs/by-name/um/umple/update.sh
index 0ec6f3e14525..b55b84c6eb29 100755
--- a/pkgs/by-name/um/umple/update.sh
+++ b/pkgs/by-name/um/umple/update.sh
@@ -42,17 +42,17 @@ umpleUrl="https://github.com/umple/umple/releases/download/$latestTag/$umpleName
 umpleHash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 \
   "$(nix-prefetch-url "$umpleUrl")")
 
-# Save version info
+# Save version info.
+# Note that the Nix package version is directly inlined so that nixpkgs-update
+# can properly detect when the version changes in the source
 jq -n \
-  --arg version "$latestVersion" \
   --arg longVersion "$longVersion" \
   --arg revision "$revision" \
-  --arg commitCount "$commitCount" \
+  --argjson commitCount "$commitCount" \
   --arg umpleUrl "$umpleUrl" \
   --arg umpleHash "$umpleHash" \
   '{
     "umple": {
-      "version": $version,
       "longVersion": $longVersion,
       "revision": $revision,
       "commitCount": $commitCount
@@ -63,5 +63,5 @@ jq -n \
     }
   }' > "$location/versions.json"
 
-# Version update is done; use nix-update for hashes and Gradle deps
-nix-update umple --version=skip
+# use nix-update for hashes and Gradle deps
+nix-update umple --version="$latestVersion"
