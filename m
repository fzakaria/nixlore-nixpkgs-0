From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] openshadinglanguage: cleanup
Date: Sat, 08 Nov 2025 15:33:24 +0000
Message-ID: <459786.patch.81e1e1d2a3a8@nixpkgs.nixlore.dev>
In-Reply-To: <459786@nixpkgs.nixlore.dev>
References: <459786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459786/commits/81e1e1d2a3a8d463290916cb23b20c6eb94d706f
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Alphabetize params
- Prefer tag over rev for fetcher
- Update homepage (former seems dead, this new one is linked from the
  GitHub repo)
---
 .../op/openshadinglanguage/package.nix        | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/op/openshadinglanguage/package.nix b/pkgs/by-name/op/openshadinglanguage/package.nix
index 5d1450f00102..7f6874b3a6bb 100644
--- a/pkgs/by-name/op/openshadinglanguage/package.nix
+++ b/pkgs/by-name/op/openshadinglanguage/package.nix
@@ -1,23 +1,23 @@
 {
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
+  bison,
+  boost,
   clang,
+  cmake,
+  fetchFromGitHub,
+  flex,
+  lib,
   libclang,
   libxml2,
-  zlib,
+  llvm,
   openexr,
   openimageio,
-  llvm,
-  boost,
-  flex,
-  bison,
   partio,
   pugixml,
+  python3,
   robin-map,
+  stdenv,
   util-linux,
-  python3,
+  zlib,
 }:
 
 let
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "AcademySoftwareFoundation";
     repo = "OpenShadingLanguage";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-+PNh4xFdH8onxK0OTnQHbdupTaB2hTgDumY0krJiWUE=";
   };
 
@@ -86,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Advanced shading language for production GI renderers";
-    homepage = "https://opensource.imageworks.com/osl.html";
+    homepage = "http://openshadinglanguage.org";
     maintainers = with lib.maintainers; [ hodapp ];
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
