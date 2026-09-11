From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] cmux: use _7zz unpack hook
Date: Fri, 11 Sep 2026 02:40:59 +0000
Message-ID: <562093.patch.7320da937872@nixpkgs.nixlore.dev>
In-Reply-To: <562093@nixpkgs.nixlore.dev>
References: <562093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562093/commits/7320da937872ff35911e0b20c490a32d53be7ac7
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The _7zz unpack hook now passes -sns- -snld by default.
---
 pkgs/by-name/cm/cmux/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/cm/cmux/package.nix b/pkgs/by-name/cm/cmux/package.nix
index a650a3dee942..e0641eecf219 100644
--- a/pkgs/by-name/cm/cmux/package.nix
+++ b/pkgs/by-name/cm/cmux/package.nix
@@ -19,11 +19,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-+MKcMChZTFiDF482mVIh6mzeyKghDMV9gLA+6BjamXw=";
   };
 
-  # -snld prevents "ERROR: Dangerous symbolic link path was ignored"
-  # -xr'!*:com.apple.*' avoids extended attributes being extracted as files
-  # from the APFS image, which would corrupt the .app bundle.
-  unpackCmd = "7zz x -snld -xr'!*:com.apple.*' $curSrc";
-
   nativeBuildInputs = [
     _7zz
     makeBinaryWrapper
