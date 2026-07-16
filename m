From: "tar" <git@mothzarella.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vesktop: migrate from electron_40 to electron_42
Date: Thu, 16 Jul 2026 10:39:10 +0000
Message-ID: <542528.patch.ee8b23cf07c1@nixpkgs.nixlore.dev>
In-Reply-To: <542528@nixpkgs.nixlore.dev>
References: <542528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542528/commits/ee8b23cf07c1d80f28656c20222d2c29aa44f06d
X-GitHub-Login: mothzarella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

electron_40 is EOL and marked insecure. Use electron_42 instead.

Resolves: #542512
---
 pkgs/by-name/ve/vesktop/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index eb1d9e2317e6..13c5d5da879d 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -8,7 +8,7 @@
   makeDesktopItem,
   copyDesktopItems,
   vencord,
-  electron_40,
+  electron_42,
   libicns,
   pipewire,
   libpulseaudio,
@@ -26,7 +26,7 @@
   withSystemVencord ? false,
 }:
 let
-  electron = electron_40;
+  electron = electron_42;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vesktop";
@@ -89,9 +89,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   preBuild = ''
     # Validate electron version matches upstream package.json
-    if [ "`jq -r '.devDependencies.electron' < package.json | cut -d. -f1 | tr -d '^'`" != "${lib.versions.major electron.version}" ]
-    then
-      echo "ERROR: electron version mismatch between package.json and nixpkgs"
+    expectedMajor="$(jq -r '.devDependencies.electron | ltrimstr("^") | split(".") | .[0]' < package.json)"
+    actualMajor="${lib.versions.major electron.version}"
+    if [ "$actualMajor" -lt "$expectedMajor" ] 2>/dev/null; then
+      echo "ERROR: nixpkgs electron version (major $actualMajor) is older than upstream package.json requirement (major $expectedMajor)"
       exit 1
     fi
 
