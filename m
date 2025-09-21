From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] openobex: fix build with cmake 4
Date: Sun, 21 Sep 2025 05:31:42 +0000
Message-ID: <444862.patch.7187f8655a8e@nixpkgs.nixlore.dev>
In-Reply-To: <444862@nixpkgs.nixlore.dev>
References: <444862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444862/commits/7187f8655a8ed00aca4d3307c32a40938cbe93fe
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openobex/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/openobex/package.nix b/pkgs/by-name/op/openobex/package.nix
index e590a556ce2b..d673c8345142 100644
--- a/pkgs/by-name/op/openobex/package.nix
+++ b/pkgs/by-name/op/openobex/package.nix
@@ -30,15 +30,18 @@ stdenv.mkDerivation rec {
 
   doInstallCheck = true;
 
-  configureFlags = [ "--enable-apps" ];
-
   patchPhase = ''
     sed -i "s!/lib/udev!$out/lib/udev!" udev/CMakeLists.txt
     sed -i "/if ( PKGCONFIG_UDEV_FOUND )/,/endif ( PKGCONFIG_UDEV_FOUND )/d" udev/CMakeLists.txt
+
+    # cmake 4 compatibility, upstream is dead
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required ( VERSION 3.1 FATAL_ERROR )" "cmake_minimum_required ( VERSION 3.10 FATAL_ERROR )"
+
     # https://sourceforge.net/p/openobex/bugs/66/
     substituteInPlace CMakeLists.txt \
-      --replace '\$'{prefix}/'$'{CMAKE_INSTALL_LIBDIR} '$'{CMAKE_INSTALL_FULL_LIBDIR} \
-      --replace '\$'{prefix}/'$'{CMAKE_INSTALL_INCLUDEDIR} '$'{CMAKE_INSTALL_FULL_INCLUDEDIR}
+      --replace-fail '\$'{prefix}/'$'{CMAKE_INSTALL_LIBDIR} '$'{CMAKE_INSTALL_FULL_LIBDIR} \
+      --replace-fail '\$'{prefix}/'$'{CMAKE_INSTALL_INCLUDEDIR} '$'{CMAKE_INSTALL_FULL_INCLUDEDIR}
   '';
 
   meta = with lib; {
