From: "Shelvacu" <git@shelvacu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liquidfun: remove
Date: Fri, 19 Dec 2025 21:21:18 +0000
Message-ID: <472515.patch.48d6f08b06bc@nixpkgs.nixlore.dev>
In-Reply-To: <472515@nixpkgs.nixlore.dev>
References: <472515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472515/commits/48d6f08b06bc86ae465b51ffc9507ed4fa1f4b04
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I attempted to bisect when liquidfun stopped building successfully; I couldn't find a specific commit becuase sometimes I was unable to build for reasons not related to this package, but I narrowed it down to inbetween:

- 93228a08630c1e815334c854555636645d0f814a 2015-03-24: builds successfully
- 414b3f2909a0a912cb7fb4a5890b7cd31867d8f1 2015-05-18: fails to build

This means that no one has been using this liquidfun package for 10 years.
---
 pkgs/by-name/li/liquidfun/package.nix | 57 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 57 deletions(-)
 delete mode 100644 pkgs/by-name/li/liquidfun/package.nix

diff --git a/pkgs/by-name/li/liquidfun/package.nix b/pkgs/by-name/li/liquidfun/package.nix
deleted file mode 100644
index 8e060bd2707c..000000000000
--- a/pkgs/by-name/li/liquidfun/package.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  stdenv,
-  requireFile,
-  cmake,
-  libGLU,
-  libGL,
-  libX11,
-  libXi,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "liquidfun";
-  version = "1.1.0";
-
-  src = requireFile {
-    url = "https://github.com/google/liquidfun/releases/download/v${version}/liquidfun-${version}";
-    sha256 = "5011a000eacd6202a47317c489e44aa753a833fb562d970e7b8c0da9de01df86";
-    name = "liquidfun-${version}.tar.gz";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    libGLU
-    libGL
-    libX11
-    libXi
-  ];
-
-  sourceRoot = "liquidfun/Box2D";
-
-  preConfigurePhases = [ "preConfigure" ];
-
-  preConfigure = ''
-    sed -i Box2D/Common/b2Settings.h -e 's@b2_maxPolygonVertices .*@b2_maxPolygonVertices 15@'
-    substituteInPlace Box2D/CMakeLists.txt --replace "Common/b2GrowableStack.h" "Common/b2GrowableStack.h Common/b2GrowableBuffer.h"
-  '';
-
-  configurePhase = ''
-    runHook preConfigure
-
-    mkdir Build
-    cd Build;
-    cmake -DBOX2D_INSTALL=ON -DBOX2D_BUILD_SHARED=ON -DCMAKE_INSTALL_PREFIX=$out ..
-
-    runHook postConfigure
-  '';
-
-  meta = {
-    description = "2D physics engine based on Box2D";
-    maintainers = with lib.maintainers; [ qknight ];
-    platforms = lib.platforms.linux;
-    hydraPlatforms = [ ];
-    license = lib.licenses.bsd2;
-    homepage = "https://google.github.io/liquidfun/";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6a29a1e02b88..376f45a9b9cf 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -957,6 +957,7 @@ mapAliases {
   linuxPackages_xen_dom0 = throw "'linuxPackages_xen_dom0' has been renamed to/replaced by 'linuxPackages'"; # Converted to throw 2025-10-27
   linuxPackages_xen_dom0_hardened = throw "'linuxPackages_xen_dom0_hardened' has been renamed to/replaced by 'linuxPackages_hardened'"; # Converted to throw 2025-10-27
   linuxstopmotion = throw "'linuxstopmotion' has been renamed to/replaced by 'stopmotion'"; # Converted to throw 2025-10-27
+  liquidfun = throw "liquidfun has been removed, as it has failed to build (and so presumed unused) for 10 years"; # Added 2025-12-19
   Literate = throw "'Literate' has been renamed to/replaced by 'literate'"; # Converted to throw 2025-10-27
   littlenavmap = throw "littlenavmap has been removed as it depends on KDE Gear 5, which has reached EOL"; # Added 2025-08-20
   live-chart = throw "live-chart has been removed as it is no longer used in Nixpkgs. livechart-2 (elementary's fork) is available as pantheon.live-chart"; # Added 2025-10-10
