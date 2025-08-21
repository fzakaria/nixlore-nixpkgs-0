From: "b521f771d8991e6f1d8e65ae05a8d783" <177119872+b521f771d8991e6f1d8e65ae05a8d783@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/41] Update package.nix
Date: Thu, 21 Aug 2025 11:31:16 +0000
Message-ID: <435551.patch.9a415bf0e9d0@nixpkgs.nixlore.dev>
In-Reply-To: <435551@nixpkgs.nixlore.dev>
References: <435551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435551/commits/9a415bf0e9d0202b1a6ea7e8fbf3a3f0031a2ec1
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnustep-back-gcc/package.nix | 23 +++-----------------
 1 file changed, 3 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/gn/gnustep-back-gcc/package.nix b/pkgs/by-name/gn/gnustep-back-gcc/package.nix
index b792bee9bfd2..b9bcbeae432a 100644
--- a/pkgs/by-name/gn/gnustep-back-gcc/package.nix
+++ b/pkgs/by-name/gn/gnustep-back-gcc/package.nix
@@ -10,34 +10,17 @@
   libXmu,
   pkg-config,
   wrapGNUstepAppsHook,
+  gnustep-back,
 }:
 
 gobjcStdenv.mkDerivation (finalAttrs: {
+  inherit (gnustep-back) version src nativeBuildInputs buildInputs meta;
   pname = "gnustep-back-gcc";
-  version = "0.32.0";
-
-  src = fetchzip {
-    url = "ftp://ftp.gnustep.org/pub/gnustep/core/gnustep-back-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-E9rg3ySRUXSVgdPLeg1WrMO8u+SHHmM2Kb/XDAYqIOQ=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    wrapGNUstepAppsHook
-  ];
-
-  buildInputs = [
-    cairo
-    fontconfig
-    freetype
-    libXft
-    libXmu
-  ];
 
   propagatedBuildInputs = [ gnustep-gui-gcc ];
 
   meta = {
-    description = "Generic backend for GNUstep";
+    description = "Generic backend for GNUstep (GCC environment)";
     mainProgram = "gpbs";
     homepage = "https://gnustep.github.io/";
     license = lib.licenses.lgpl2Plus;
