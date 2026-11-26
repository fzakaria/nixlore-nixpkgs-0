From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libvpx: add pkgConfigModules/testMetaPkgConfig
Date: Thu, 26 Nov 2026 10:18:05 +0000
Message-ID: <593539.patch.6c1cd1aa6421@nixpkgs.nixlore.dev>
In-Reply-To: <593539@nixpkgs.nixlore.dev>
References: <593539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593539/commits/6c1cd1aa6421347f53b6618062cb82ac02b85f6e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvpx/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libvpx/package.nix b/pkgs/by-name/li/libvpx/package.nix
index f0bb4b319bfc..a4b94e1e3989 100644
--- a/pkgs/by-name/li/libvpx/package.nix
+++ b/pkgs/by-name/li/libvpx/package.nix
@@ -47,6 +47,7 @@
   # for passthru.tests
   ffmpeg,
   gst_all_1,
+  testers,
 }:
 
 let
@@ -261,6 +262,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.tests = {
     inherit (gst_all_1) gst-plugins-good;
     ffmpeg = ffmpeg.override { withVpx = true; };
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
   __structuredAttrs = true;
@@ -272,5 +274,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     maintainers = [ ];
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "vpx" ];
   };
 })
