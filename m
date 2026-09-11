From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] linear: use _7zz unpack hook
Date: Fri, 11 Sep 2026 02:41:00 +0000
Message-ID: <562093.patch.f8c2153b9cfc@nixpkgs.nixlore.dev>
In-Reply-To: <562093@nixpkgs.nixlore.dev>
References: <562093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562093/commits/f8c2153b9cfc8633ca7aef895581ac2bef7ca84e
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The _7zz unpack hook now passes -sns- -snld by default.
---
 pkgs/by-name/li/linear/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/li/linear/package.nix b/pkgs/by-name/li/linear/package.nix
index c7052fffb023..0e76990633cd 100644
--- a/pkgs/by-name/li/linear/package.nix
+++ b/pkgs/by-name/li/linear/package.nix
@@ -21,11 +21,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   sourceRoot = "Linear";
 
-  # -snld prevents "ERROR: Dangerous symbolic link path was ignored".
-  # -xr'!*:com.apple.*' prevents macOS extended attributes from being
-  # extracted as regular files, which corrupts the .app bundle.
-  unpackCmd = "7zz x -snld -xr'!*:com.apple.*' $curSrc";
-
   installPhase = ''
     runHook preInstall
 
