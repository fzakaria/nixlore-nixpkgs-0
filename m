From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos-install: add root directory ownership check"
Date: Tue, 12 Aug 2025 19:25:30 +0000
Message-ID: <433174.patch.39d9b2825b70@nixpkgs.nixlore.dev>
In-Reply-To: <433174@nixpkgs.nixlore.dev>
References: <433174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433174/commits/39d9b2825b702e034cbf9a3c350a53f8b62ac4c8
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit aa822ab65720cdd8beb04a52bc60aae15d13d609.
---
 pkgs/by-name/ni/nixos-install/nixos-install.sh | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-install/nixos-install.sh b/pkgs/by-name/ni/nixos-install/nixos-install.sh
index b15103c5ce14..2a592223a921 100755
--- a/pkgs/by-name/ni/nixos-install/nixos-install.sh
+++ b/pkgs/by-name/ni/nixos-install/nixos-install.sh
@@ -122,14 +122,6 @@ while [[ "$checkPath" != "/" ]]; do
     checkPath="$(dirname "$checkPath")"
 done
 
-# Check if the mount point root directory is owned by root
-if [[ "$(stat -c '%u:%g' "$mountPoint")" != "0:0" ]]; then
-    echo "$0: $mountPoint is not owned by root:root (owned by $(stat -c '%U:%G' "$mountPoint"))"
-    echo "$0: installation root directory must be owned by root to avoid system issues"
-    echo "$0: run 'sudo chown root:root $mountPoint' to fix this"
-    exit 1
-fi
-
 # Verify that user is not trying to use attribute building and flake
 # at the same time
 if [[ -z $buildingAttribute && -n $flake ]]; then
