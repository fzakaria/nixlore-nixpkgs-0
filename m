From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypillowfight: 0.3.0-unstable-2024-07-07 -> 0.3.1
Date: Tue, 12 Aug 2025 17:16:07 +0000
Message-ID: <433141.patch.7b0551b4abde@nixpkgs.nixlore.dev>
In-Reply-To: <433141@nixpkgs.nixlore.dev>
References: <433141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433141/commits/7b0551b4abde7165361c66fb6c9d06fbc23ac4fd
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pypillowfight/default.nix        | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pypillowfight/default.nix b/pkgs/development/python-modules/pypillowfight/default.nix
index 8c001b7ebf82..9ec399be3adb 100644
--- a/pkgs/development/python-modules/pypillowfight/default.nix
+++ b/pkgs/development/python-modules/pypillowfight/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitLab,
   pillow,
@@ -8,7 +9,7 @@
 }:
 buildPythonPackage rec {
   pname = "pypillowfight";
-  version = "0.3.0-unstable-2024-07-07";
+  version = "0.3.1";
   pyproject = true;
 
   src = fetchFromGitLab {
@@ -16,12 +17,11 @@ buildPythonPackage rec {
     group = "World";
     owner = "OpenPaperwork";
     repo = "libpillowfight";
-    # Currently no tagged release past 0.3.0 and we need these patches to fix Python 3.12 compat
-    rev = "4d5f739b725530cd61e709071d31e9f707c64bd6";
-    hash = "sha256-o5FzUSDq0lwkXGXRMsS5NB/Mp4Ie833wkxKPziR23f4=";
+    tag = version;
+    hash = "sha256-ZH1Eg8GLe3LZ7elohQCYCToEvx8bGaRSrcsT+qSY9s4=";
   };
 
-  prePatch = ''
+  postPatch = ''
     echo '#define INTERNAL_PILLOWFIGHT_VERSION "${version}"' > src/pillowfight/_version.h
   '';
 
@@ -32,6 +32,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [ pytestCheckHook ];
 
   meta = {
+    # Package has non-portable behavior that makes it not work on Darwin
+    # https://github.com/NixOS/nixpkgs/pull/433141#issuecomment-3180885173
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Library containing various image processing algorithms";
     inherit (src.meta) homepage;
     license = lib.licenses.gpl3Plus;
