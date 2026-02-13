From: "jakobkukla" <jakob.kukla@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spaghettikart: remove yaml-cpp cmake4 patch
Date: Fri, 13 Feb 2026 17:44:13 +0000
Message-ID: <490173.patch.ff741113c32c@nixpkgs.nixlore.dev>
In-Reply-To: <490173@nixpkgs.nixlore.dev>
References: <490173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490173/commits/ff741113c32cf54e238932d5b455f58d232d2451
X-GitHub-Login: jakobkukla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spaghettikart/package.nix | 15 +--------------
 1 file changed, 1 insertion(+), 14 deletions(-)

diff --git a/pkgs/by-name/sp/spaghettikart/package.nix b/pkgs/by-name/sp/spaghettikart/package.nix
index 409e1758a667..9a592dcff4ab 100644
--- a/pkgs/by-name/sp/spaghettikart/package.nix
+++ b/pkgs/by-name/sp/spaghettikart/package.nix
@@ -108,19 +108,6 @@ let
     hash = "sha256-zhRFEmPYNFLqQCfvdAaG5VBNle9Qm8FepIIIrT9sh88=";
   };
 
-  # Include cmake4 patch
-  # Remove when yaml-cpp.src is updated to include it
-  yaml-patched = applyPatches {
-    src = yaml-cpp.src;
-    patches = [
-      (fetchpatch {
-        name = "yaml-cpp-fix-cmake-4.patch";
-        url = "https://github.com/jbeder/yaml-cpp/commit/c2680200486572baf8221ba052ef50b58ecd816e.patch";
-        hash = "sha256-1kXRa+xrAbLEhcJxNV1oGHPmayj1RNIe6dDWXZA3mUA=";
-      })
-    ];
-  };
-
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "spaghettikart";
@@ -209,7 +196,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_THREADPOOL" "${thread_pool}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_TINYXML2" "${tinyxml-2}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_TOMLPLUSPLUS" "${tomlplusplus.src}")
-    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_YAML-CPP" "${yaml-patched}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_YAML-CPP" "${yaml-cpp.src}")
   ];
 
   strictDeps = true;
