From: "jakobkukla" <jakob.kukla@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yaml-cpp: 0.8.0 -> 0.9.0
Date: Fri, 13 Feb 2026 17:44:12 +0000
Message-ID: <490173.patch.71bc1cc0549d@nixpkgs.nixlore.dev>
In-Reply-To: <490173@nixpkgs.nixlore.dev>
References: <490173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490173/commits/71bc1cc0549d88e817963e17a685bfd0e9080241
X-GitHub-Login: jakobkukla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaml-cpp/package.nix | 25 ++++++-------------------
 1 file changed, 6 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ya/yaml-cpp/package.nix b/pkgs/by-name/ya/yaml-cpp/package.nix
index 284372846afb..a634218ab4f2 100644
--- a/pkgs/by-name/ya/yaml-cpp/package.nix
+++ b/pkgs/by-name/ya/yaml-cpp/package.nix
@@ -10,30 +10,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "yaml-cpp";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "jbeder";
     repo = "yaml-cpp";
-    rev = finalAttrs.version;
-    hash = "sha256-J87oS6Az1/vNdyXu3L7KmUGWzU0IAkGrGMUUha+xDXI=";
+    rev = "yaml-cpp-${finalAttrs.version}";
+    hash = "sha256-+FOsPQY44h1g9tEw3O281LkiYKXdW2jnFKw+oTRkhGw=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "yaml-cpp-fix-cmake-4.patch";
-      url = "https://github.com/jbeder/yaml-cpp/commit/c2680200486572baf8221ba052ef50b58ecd816e.patch";
-      hash = "sha256-1kXRa+xrAbLEhcJxNV1oGHPmayj1RNIe6dDWXZA3mUA=";
-    })
-    # Fix build with gcc15
-    # https://github.com/jbeder/yaml-cpp/pull/1310
-    (fetchpatch {
-      name = "yaml-cpp-add-include-cstdint-gcc15.patch";
-      url = "https://github.com/jbeder/yaml-cpp/commit/7b469b4220f96fb3d036cf68cd7bd30bd39e61d2.patch";
-      hash = "sha256-4Mua6cYD8UR+fJfFeu0fdYVFprsiuF89HvbaTByz9nI=";
-    })
-  ];
-
   strictDeps = true;
 
   nativeBuildInputs = [
@@ -48,7 +33,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "yaml-cpp-";
+  };
 
   meta = {
     description = "YAML parser and emitter for C++";
