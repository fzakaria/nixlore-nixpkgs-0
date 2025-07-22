From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/56] Revert "nixos-install: Disable min-free"
Date: Tue, 22 Jul 2025 00:24:08 +0000
Message-ID: <427276.patch.04ebb78b388e@nixpkgs.nixlore.dev>
In-Reply-To: <427276@nixpkgs.nixlore.dev>
References: <427276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427276/commits/04ebb78b388e13d104b2d2c4515f9cb756f7ac41
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 57da0b06245ceb53d4ba43926ef14980f44221e1.
---
 pkgs/by-name/ni/nixos-install/nixos-install.sh | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-install/nixos-install.sh b/pkgs/by-name/ni/nixos-install/nixos-install.sh
index 6c7906ebfead..2a592223a921 100755
--- a/pkgs/by-name/ni/nixos-install/nixos-install.sh
+++ b/pkgs/by-name/ni/nixos-install/nixos-install.sh
@@ -106,8 +106,6 @@ while [ "$#" -gt 0 ]; do
     esac
 done
 
-extraBuildFlags+=('--option' 'min-free' '0')
-
 if ! test -e "$mountPoint"; then
     echo "mount point $mountPoint doesn't exist"
     exit 1
