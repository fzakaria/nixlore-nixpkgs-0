From: "eveeifyeve" <open-source@eveeifyeve.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] distroav: migrate to ndi
Date: Sun, 30 Aug 2026 15:23:58 +0000
Message-ID: <558084.patch.d0b6d0d2f339@nixpkgs.nixlore.dev>
In-Reply-To: <558084@nixpkgs.nixlore.dev>
References: <558084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558084/commits/d0b6d0d2f33970f7029b01ac4e7c66a00b54d01e
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/distroav/package.nix         | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/distroav/package.nix b/pkgs/applications/video/obs-studio/plugins/distroav/package.nix
index f147e82a68df..062f8154ab06 100644
--- a/pkgs/applications/video/obs-studio/plugins/distroav/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/distroav/package.nix
@@ -5,7 +5,7 @@
   obs-studio,
   cmake,
   qt6,
-  ndi-6,
+  ndi,
   curl,
 }:
 
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     obs-studio
     qt6.qtbase
-    ndi-6
+    ndi
     curl
   ];
 
@@ -37,12 +37,12 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     # Add path (variable added in hardcode-ndi-path.patch
-    substituteInPlace src/plugin-main.cpp --replace-fail "@NDI@" "${ndi-6}"
+    substituteInPlace src/plugin-main.cpp --replace-fail "@NDI@" "${ndi}"
 
     # Replace bundled NDI SDK with the upstream version
     # (This fixes soname issues)
     rm -rf lib/ndi
-    ln -s ${ndi-6}/include lib/ndi
+    ln -s ${ndi}/include lib/ndi
   '';
 
   cmakeFlags = [ "-DENABLE_QT=ON" ];
