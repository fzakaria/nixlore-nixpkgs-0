From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jellyfin: fix update script
Date: Mon, 26 Oct 2026 13:01:56 +0000
Message-ID: <579211.patch.bf316c9c2a77@nixpkgs.nixlore.dev>
In-Reply-To: <579211@nixpkgs.nixlore.dev>
References: <579211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579211/commits/bf316c9c2a7763dfae6171b3e1622401831ddfec
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin-web/package.nix | 4 +---
 pkgs/by-name/je/jellyfin/package.nix     | 2 +-
 pkgs/by-name/je/jellyfin/update.sh       | 7 ++++++-
 3 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-web/package.nix b/pkgs/by-name/je/jellyfin-web/package.nix
index aeaf2f106c1e..4bb71e6031a6 100644
--- a/pkgs/by-name/je/jellyfin-web/package.nix
+++ b/pkgs/by-name/je/jellyfin-web/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   buildNpmPackage,
   nodejs_24,
-  nix-update-script,
   pkg-config,
   xcbuild,
   pango,
@@ -16,6 +15,7 @@ buildNpmPackage (finalAttrs: {
   version = "12.2";
 
   src =
+    # updated together with jellyfin by its update script
     assert finalAttrs.version == jellyfin.version;
     fetchFromGitHub {
       owner = "jellyfin";
@@ -58,8 +58,6 @@ buildNpmPackage (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "Web Client for Jellyfin";
     homepage = "https://jellyfin.org/";
diff --git a/pkgs/by-name/je/jellyfin/package.nix b/pkgs/by-name/je/jellyfin/package.nix
index 91eca5cb16e6..44cf85f59e3b 100644
--- a/pkgs/by-name/je/jellyfin/package.nix
+++ b/pkgs/by-name/je/jellyfin/package.nix
@@ -15,7 +15,7 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "jellyfin";
-  version = "12.2"; # ensure that jellyfin-web has matching version
+  version = "12.2";
 
   src = fetchFromGitHub {
     owner = "jellyfin";
diff --git a/pkgs/by-name/je/jellyfin/update.sh b/pkgs/by-name/je/jellyfin/update.sh
index 918b68940cad..593b3ce78866 100755
--- a/pkgs/by-name/je/jellyfin/update.sh
+++ b/pkgs/by-name/je/jellyfin/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=./. -i bash -p curl jq common-updater-scripts gnused nix coreutils
+#!nix-shell -I nixpkgs=./. -i bash -p curl jq common-updater-scripts nix-update gnused nix coreutils
 
 set -euo pipefail
 
@@ -13,4 +13,9 @@ fi
 
 update-source-version jellyfin "$latestVersion"
 
+# jellyfin-web asserts its version matches jellyfin's, so bump it manually
+# and only let nix-update refresh the hashes
+sed -i "s|version = \"$currentVersion\";|version = \"$latestVersion\";|" pkgs/by-name/je/jellyfin-web/package.nix
+nix-update jellyfin-web --version=skip
+
 $(nix-build . -A jellyfin.fetch-deps --no-out-link)
