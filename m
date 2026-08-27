From: "Stephen" <bystephenx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rockxy: support APFS disk images
Date: Thu, 27 Aug 2026 02:59:43 +0000
Message-ID: <556901.patch.3719a9474a45@nixpkgs.nixlore.dev>
In-Reply-To: <556901@nixpkgs.nixlore.dev>
References: <556901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556901/commits/3719a9474a45e57db5dadf4a02635f8648862f0e
X-GitHub-Login: LocNguyenHuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rockxy/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/rockxy/package.nix b/pkgs/by-name/ro/rockxy/package.nix
index a5ed5ea0497e..0c8f78d45e24 100644
--- a/pkgs/by-name/ro/rockxy/package.nix
+++ b/pkgs/by-name/ro/rockxy/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
-  undmg,
+  _7zz,
   versionCheckHook,
   writeShellScript,
   re-plistbuddy,
@@ -36,7 +36,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   dontBuild = true;
   dontFixup = true;
 
-  nativeBuildInputs = [ undmg ];
+  # Rockxy's DMG uses APFS, which is unsupported by undmg.
+  # Preserve symlinks and ignore Apple extended-attribute streams so they are
+  # not extracted as files that would invalidate the signed app bundle.
+  unpackCmd = "7zz x -snld -xr'!*:com.apple.*' $curSrc";
+
+  nativeBuildInputs = [ _7zz ];
 
   sourceRoot = ".";
 
