From: "Katalin Rebhan" <me@dblsaiko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] open5gs: remove extra compiler flags
Date: Sun, 21 Sep 2025 21:35:29 +0000
Message-ID: <445075.patch.6f420216e550@nixpkgs.nixlore.dev>
In-Reply-To: <445075@nixpkgs.nixlore.dev>
References: <445075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445075/commits/6f420216e550e4b09f59642ae374763fd51027f9
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be no longer needed with GCC and additionally breaks the
build with Clang.
---
 pkgs/by-name/op/open5gs/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/op/open5gs/package.nix b/pkgs/by-name/op/open5gs/package.nix
index 3b11a43d651c..d4e30914a6f8 100644
--- a/pkgs/by-name/op/open5gs/package.nix
+++ b/pkgs/by-name/op/open5gs/package.nix
@@ -90,14 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
     usrsctp
   ];
 
-  # For subproject
-  env = {
-    NIX_CFLAGS_COMPILE = toString [
-      "-Wno-error=array-bounds"
-      "-Wno-error=stringop-overflow"
-    ];
-  };
-
   preConfigure = ''
     cp -R --no-preserve=mode,ownership ${finalAttrs.diameter} subprojects/freeDiameter
     cp -R --no-preserve=mode,ownership ${finalAttrs.libtins} subprojects/libtins
