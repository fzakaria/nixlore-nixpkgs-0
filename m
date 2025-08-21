From: "b521f771d8991e6f1d8e65ae05a8d783" <177119872+b521f771d8991e6f1d8e65ae05a8d783@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/41] Update package.nix
Date: Thu, 21 Aug 2025 11:31:31 +0000
Message-ID: <435551.patch.8d98efb5d1d8@nixpkgs.nixlore.dev>
In-Reply-To: <435551@nixpkgs.nixlore.dev>
References: <435551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435551/commits/8d98efb5d1d84d54f02587d6a0ddbd941f082762
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnustep-gui-gcc/package.nix | 23 ++++-----------------
 1 file changed, 4 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/gn/gnustep-gui-gcc/package.nix b/pkgs/by-name/gn/gnustep-gui-gcc/package.nix
index 37d24e947360..95e6d75d6d3f 100644
--- a/pkgs/by-name/gn/gnustep-gui-gcc/package.nix
+++ b/pkgs/by-name/gn/gnustep-gui-gcc/package.nix
@@ -4,37 +4,22 @@
   fetchzip,
   gnustep-base-gcc,
   wrapGNUstepAppsHook,
+  gnustep-gui
 }:
 
 gobjcStdenv.mkDerivation (finalAttrs: {
-  version = "0.32.0";
+  inherit (gnustep-gui) version src nativeBuildInputs patches;
   pname = "gnustep-gui-gcc";
 
-  src = fetchzip {
-    url = "ftp://ftp.gnustep.org/pub/gnustep/core/gnustep-gui-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-HEH80P51mnLRt4+d+gzpGCv4u6oOdf+x68CcvkR6G/o=";
-  };
-
-  nativeBuildInputs = [ wrapGNUstepAppsHook ];
-
   propagatedBuildInputs = [ gnustep-base-gcc ];
 
-  patches = [
-    ../gnustep-gui/fixup-all.patch
-  ];
-
   meta = {
-    changelog = "https://github.com/gnustep/libs-gui/releases/tag/gui-${
-      builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
-    }";
-    description = "GUI class library of GNUstep";
-    homepage = "https://gnustep.github.io/";
-    license = lib.licenses.lgpl2Plus;
+    inherit (gnustep-gui.meta) changelog homepage license platforms;
+    description = "GUI class library of GNUstep (GCC Environment)";
     maintainers = with lib.maintainers; [
       ashalkhakov
       dblsaiko
       matthewbauer
     ];
-    platforms = lib.platforms.linux;
   };
 })
