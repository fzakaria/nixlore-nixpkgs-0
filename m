From: "pi" <pi@localhost>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] synology-drive-client: 4.2.0-20058 -> 4.2.1-20062
Date: Sat, 31 Oct 2026 10:15:18 +0000
Message-ID: <581327.patch.4c828e0e5dca@nixpkgs.nixlore.dev>
In-Reply-To: <581327@nixpkgs.nixlore.dev>
References: <581327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581327/commits/4c828e0e5dcad36d79a43f858e57cfc1116af27d
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/synology-drive-client/package.nix | 6 +++---
 pkgs/by-name/sy/synology-drive-client/update.sh   | 6 +++++-
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sy/synology-drive-client/package.nix b/pkgs/by-name/sy/synology-drive-client/package.nix
index e438ba307530..21b15c41abdc 100644
--- a/pkgs/by-name/sy/synology-drive-client/package.nix
+++ b/pkgs/by-name/sy/synology-drive-client/package.nix
@@ -20,7 +20,7 @@
 let
   pname = "synology-drive-client";
   baseUrl = "https://global.synologydownload.com/download/Utility/SynologyDriveClient";
-  version = "4.2.0-20058";
+  version = "4.2.1-20062";
   buildNumberFn = ver: lib.last (lib.splitString "-" ver);
   meta = {
     description = "Desktop application to synchronize files and folders between the computer and the Synology Drive server";
@@ -49,7 +49,7 @@ let
 
     src = fetchurl {
       url = "${baseUrl}/${finalAttrs.version}/Ubuntu/Installer/synology-drive-client-${buildNumberFn finalAttrs.version}.x86_64.deb";
-      sha256 = "sha256-QwAx/fWhLmVc5c/GuWTZtcvd3rzNvz+mtWYFRsuR+Z0=";
+      sha256 = "sha256-4LU72OLmZvvwgHObova5NYascIf13kuRvAE+ii38QPU=";
     };
 
     nativeBuildInputs = [
@@ -137,7 +137,7 @@ let
 
     src = fetchurl {
       url = "${baseUrl}/${finalAttrs.version}/Mac/Installer/synology-drive-client-${buildNumberFn finalAttrs.version}.dmg";
-      sha256 = "sha256-oFkyG1ip3+ff9hhRapD4a/Hj+ZrKcEWudIKr4OMtYJQ=";
+      sha256 = "sha256-JWB7za62cytVMRNlJlhYeb8M5J1q8CgeNELB0AMHxE0=";
     };
 
     nativeBuildInputs = [
diff --git a/pkgs/by-name/sy/synology-drive-client/update.sh b/pkgs/by-name/sy/synology-drive-client/update.sh
index a72dfbed866e..c626650fed33 100755
--- a/pkgs/by-name/sy/synology-drive-client/update.sh
+++ b/pkgs/by-name/sy/synology-drive-client/update.sh
@@ -3,7 +3,11 @@
 
 set -euo pipefail
 
-version=$(curl -s "https://www.synology.com/api/releaseNote/findChangeLog?identify=SynologyDriveClient&lang=en-uk" | jq -r '.info.versions | to_entries[0].value.all_versions[0].version')
+version=$(curl -s "https://www.synology.com/api/releaseNote/findChangeLog?identify=SynologyDriveClient&lang=en-uk" | jq -r '
+  [ .info.versions[].all_versions[].version ]
+  | sort_by([scan("[0-9]+")] | map(tonumber))
+  | last
+')
 build="${version##*-}"
 
 update_hash() {
