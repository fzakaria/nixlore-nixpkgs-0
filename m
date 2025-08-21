From: "b521f771d8991e6f1d8e65ae05a8d783" <177119872+b521f771d8991e6f1d8e65ae05a8d783@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/41] Update package.nix
Date: Thu, 21 Aug 2025 11:31:34 +0000
Message-ID: <435551.patch.20f1df2ba051@nixpkgs.nixlore.dev>
In-Reply-To: <435551@nixpkgs.nixlore.dev>
References: <435551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435551/commits/20f1df2ba051dceca452422a4cfb2da6a8dab312
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnustep-make-gcc/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gn/gnustep-make-gcc/package.nix b/pkgs/by-name/gn/gnustep-make-gcc/package.nix
index 6320cec7332d..82332affbcba 100644
--- a/pkgs/by-name/gn/gnustep-make-gcc/package.nix
+++ b/pkgs/by-name/gn/gnustep-make-gcc/package.nix
@@ -12,17 +12,12 @@ gobjcStdenv.mkDerivation (finalAttrs: {
   pname = "gnustep-make-gcc";
 
   meta = {
-    changelog = "https://github.com/gnustep/tools-make/releases/tag/make-${
-      builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
-    }";
-    description = "Build manager for GNUstep";
-    homepage = "https://gnustep.github.io/";
-    license = lib.licenses.lgpl2Plus;
+    inherit (gnustep-make.meta) changelog homepage license platforms;
+    description = "Build manager for GNUstep (GCC environment)";
     maintainers = with lib.maintainers; [
       ashalkhakov
       dblsaiko
       matthewbauer
     ];
-    platforms = lib.platforms.unix;
   };
 })
