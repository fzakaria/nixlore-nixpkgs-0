From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/3]_python3Packages.async-tiff:_0.7.1_=E2=86=92_0.7.2?=
Date: Sat, 20 Jun 2026 20:20:35 +0000
Message-ID: <533716.patch.55edb2cc8235@nixpkgs.nixlore.dev>
In-Reply-To: <533716@nixpkgs.nixlore.dev>
References: <533716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533716/commits/55edb2cc8235cc1ee455175bff7139552c5438e9
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/async-tiff/default.nix          | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/async-tiff/default.nix b/pkgs/development/python-modules/async-tiff/default.nix
index b1291723dfdf..78d1499b503d 100644
--- a/pkgs/development/python-modules/async-tiff/default.nix
+++ b/pkgs/development/python-modules/async-tiff/default.nix
@@ -2,7 +2,6 @@
   # utils
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
   lib,
   rustPlatform,
 
@@ -20,24 +19,17 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "async-tiff";
-  version = "0.7.1";
+  version = "0.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "developmentseed";
     repo = "async-tiff";
     tag = "py-v${finalAttrs.version}";
-    hash = "sha256-o77iYqzBCloE5xgn0Sa6SWbrCMgnNuZwQ2MZ0wgtNew=";
+    hash = "sha256-F2pweyNQMvSZeOn6kNcfk3cPqvaP1d7yAT/ygJvWxjo=";
     fetchSubmodules = true;
   };
 
-  patches = [
-    (fetchpatch2 {
-      url = "https://github.com/developmentseed/async-tiff/commit/c7db2fc693089f3326328cc59863f8a9a6dd1cb9.patch?full_index=1";
-      hash = "sha256-FsOZk8KZ3guqIoECYRsBQMEq8TrAQn9Z01NqUJAQOu8=";
-    })
-  ];
-
   postPatch = ''
     cd python
   '';
@@ -50,7 +42,7 @@ buildPythonPackage (finalAttrs: {
     pname = finalAttrs.pname;
     version = finalAttrs.version;
     src = finalAttrs.src;
-    hash = "sha256-AKa4SsBYBCabMlYJqTcbHv9Z7ouqtiIEK0el/i/fo6I=";
+    hash = "sha256-7iT1ZIdwlztHFEGEseEQEHzY/vqjXX/X6s5Uc3WaKxc=";
 
     preBuild = ''
       cd python
