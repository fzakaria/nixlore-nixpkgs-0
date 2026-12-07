From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] spaghettikart: simplify fetchFromGithub
Date: Mon, 07 Dec 2026 07:29:27 +0000
Message-ID: <598642.patch.9d48c9c10a4f@nixpkgs.nixlore.dev>
In-Reply-To: <598642@nixpkgs.nixlore.dev>
References: <598642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598642/commits/9d48c9c10a4f44f8bcae113d8c0d3b43ba1d311d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 06185227ee3947b21aef72e224ac8ec1ac6f48c2)
---
 pkgs/by-name/sp/spaghettikart/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sp/spaghettikart/package.nix b/pkgs/by-name/sp/spaghettikart/package.nix
index 3348b01f9d55..4dee572bad2d 100644
--- a/pkgs/by-name/sp/spaghettikart/package.nix
+++ b/pkgs/by-name/sp/spaghettikart/package.nix
@@ -110,14 +110,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "HarbourMasters";
     repo = "SpaghettiKart";
     tag = finalAttrs.version;
-    hash = "sha256-XEsOtt2Xg/HyYw07YGXTIBOCtIDbh3hmaBEQpbFVFYc=";
+    hash = "sha256-f8/rcvx6rKAwwuT8FOPvJdIkvs56d5rEKy3jxXPKzUc=";
     fetchSubmodules = true;
-    deepClone = true;
-    postFetch = ''
+    postCheckout = ''
       cd $out
       (git describe --tags HEAD 2>/dev/null || echo "") > PROJECT_VERSION
       git log --pretty=format:%h -1 > PROJECT_VERSION_PATCH
-      rm -rf .git
     '';
   };
 
@@ -208,16 +206,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace CMakeLists.txt \
-    --replace-fail "COMMAND git describe --tags" "COMMAND echo $(cat PROJECT_VERSION)" \
-    --replace-fail "COMMAND git log --pretty=format:%h -1" "COMMAND echo $(cat PROJECT_VERSION_PATCH)"
+      --replace-fail "COMMAND git describe --tags" "COMMAND echo $(cat PROJECT_VERSION)" \
+      --replace-fail "COMMAND git log --pretty=format:%h -1" "COMMAND echo $(cat PROJECT_VERSION_PATCH)"
 
     # We need to use GetAppDirectoryPath on nix or else it crashes
     substituteInPlace src/port/GameExtractor.cpp \
-    --replace-fail "const std::string assets_path = Ship::Context::GetAppBundlePath();" "const std::string assets_path = Ship::Context::GetAppDirectoryPath();"
+      --replace-fail "const std::string assets_path = Ship::Context::GetAppBundlePath();" "const std::string assets_path = Ship::Context::GetAppDirectoryPath();"
 
     # fix building with fmt_12
     substituteInPlace torch/lib/miniz/zip_file.hpp \
-    --replace-fail '#include <cstdint>' '#include <cstdint>''\n#include <cstring>'
+      --replace-fail '#include <cstdint>' '#include <cstdint>''\n#include <cstring>'
   '';
 
   postBuild = ''
