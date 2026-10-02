From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openexr: enable structuredAttrs, modernize
Date: Fri, 02 Oct 2026 12:33:31 +0000
Message-ID: <569427.patch.8fbb3a6728b4@nixpkgs.nixlore.dev>
In-Reply-To: <569427@nixpkgs.nixlore.dev>
References: <569427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569427/commits/8fbb3a6728b46c2660c46d103290435621c62f50
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openexr/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/openexr/package.nix b/pkgs/by-name/op/openexr/package.nix
index f53707abe611..9c83463b8331 100644
--- a/pkgs/by-name/op/openexr/package.nix
+++ b/pkgs/by-name/op/openexr/package.nix
@@ -12,14 +12,14 @@
   python3Packages,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "openexr";
   version = "3.5.1";
 
   src = fetchFromGitHub {
     owner = "AcademySoftwareFoundation";
     repo = "openexr";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-a+OWifnXplV9SLicOnVOpaSD8+lwBx6j1/I40O26p/s=";
   };
 
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
   # tests are determined to use /var/tmp on unix
   postPatch = ''
     cat <(find . -name tmpDir.h) <(echo src/test/OpenEXRCoreTest/main.cpp) | while read -r f ; do
-      substituteInPlace $f --replace '/var/tmp' "$TMPDIR"
+      substituteInPlace $f --replace-fail '/var/tmp' "$TMPDIR"
     done
   '';
 
@@ -97,12 +97,14 @@ stdenv.mkDerivation rec {
     python = python3Packages.openexr;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "High dynamic-range (HDR) image file format";
     homepage = "https://www.openexr.com";
-    changelog = "https://github.com/AcademySoftwareFoundation/OpenEXR/blob/v${version}/CHANGES.md";
+    changelog = "https://github.com/AcademySoftwareFoundation/OpenEXR/blob/v${finalAttrs.version}/CHANGES.md";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ paperdigits ];
     platforms = lib.platforms.all;
   };
-}
+})
