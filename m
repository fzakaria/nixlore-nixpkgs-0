From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] libv3270: 5.4 -> 5.5.0
Date: Tue, 18 Nov 2025 01:49:41 +0000
Message-ID: <462751.patch.819d75ced38d@nixpkgs.nixlore.dev>
In-Reply-To: <462751@nixpkgs.nixlore.dev>
References: <462751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462751/commits/819d75ced38dcde7945ed03ab1808c96bb0d0784
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/PerryWerneck/libv3270/releases/tag/5.5.0
Diff: https://github.com/PerryWerneck/libv3270/compare/5.4...5.5.0
---
 pkgs/by-name/li/libv3270/package.nix | 22 ++++++----------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/li/libv3270/package.nix b/pkgs/by-name/li/libv3270/package.nix
index 8f5e3a8b4808..e1dcdbdf5271 100644
--- a/pkgs/by-name/li/libv3270/package.nix
+++ b/pkgs/by-name/li/libv3270/package.nix
@@ -2,32 +2,28 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  autoconf,
-  automake,
-  libtool,
-  which,
   pkg-config,
   gtk3,
   lib3270,
+  meson,
+  ninja,
 }:
 
 stdenv.mkDerivation rec {
   pname = "libv3270";
-  version = "5.4";
+  version = "5.5.0";
 
   src = fetchFromGitHub {
     owner = "PerryWerneck";
     repo = "libv3270";
     rev = version;
-    hash = "sha256-Z3FvxPa1pfeECxfB5ZL6gwhkbTKFpfO3D/zLVLF+uiI=";
+    hash = "sha256-Cn/to1/7mH1Ygjcx12mMf52PTcz4smy/+bwWH1mbT9s=";
   };
 
   nativeBuildInputs = [
-    which
     pkg-config
-    autoconf
-    automake
-    libtool
+    meson
+    ninja
   ];
 
   buildInputs = [
@@ -42,12 +38,6 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  preConfigure = ''
-    mkdir -p scripts
-    touch scripts/config.rpath
-    NOCONFIGURE=1 sh ./autogen.sh
-  '';
-
   enableParallelBuilding = true;
 
   meta = with lib; {
