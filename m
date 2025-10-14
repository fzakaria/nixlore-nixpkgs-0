From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] libdisplay-info: replace v4l-utils with libv4l
Date: Tue, 14 Oct 2025 17:56:33 +0000
Message-ID: <452012.patch.343c5170016d@nixpkgs.nixlore.dev>
In-Reply-To: <452012@nixpkgs.nixlore.dev>
References: <452012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452012/commits/343c5170016d47c770e95a51cbaec8fbba1aa0f2
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this project only depends on the v4l libraries, not the utilities
---
 pkgs/by-name/li/libdisplay-info/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libdisplay-info/generic.nix b/pkgs/by-name/li/libdisplay-info/generic.nix
index 17f0574c52c4..6e5cde541177 100644
--- a/pkgs/by-name/li/libdisplay-info/generic.nix
+++ b/pkgs/by-name/li/libdisplay-info/generic.nix
@@ -13,7 +13,7 @@
   ninja,
   python3,
   hwdata,
-  v4l-utils,
+  libv4l,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (stdenv.hostPlatform.emulatorAvailable buildPackages) [
     # Only used for tests, which we cannot run without an emulator
-    v4l-utils
+    libv4l
   ];
 
   postPatch = ''
