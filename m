From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.highdicom: 0.27.0 -> 0.29.0
Date: Wed, 18 Nov 2026 03:34:34 +0000
Message-ID: <589738.patch.3e82633cfa37@nixpkgs.nixlore.dev>
In-Reply-To: <589738@nixpkgs.nixlore.dev>
References: <589738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589738/commits/3e82633cfa37b4d75b91eb123a460f0181518dc0
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/highdicom/default.nix          | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/highdicom/default.nix b/pkgs/development/python-modules/highdicom/default.nix
index f2f25f28ba6b..d548d7b4d893 100644
--- a/pkgs/development/python-modules/highdicom/default.nix
+++ b/pkgs/development/python-modules/highdicom/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
   pytestCheckHook,
   numpy,
   pillow,
@@ -17,24 +16,16 @@
 
 buildPythonPackage rec {
   pname = "highdicom";
-  version = "0.27.0";
+  version = "0.29.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ImagingDataCommons";
     repo = "highdicom";
     tag = "v${version}";
-    hash = "sha256-Tfy7u5MVapRE24CZLFzTnYChnH9JJ9V7FuUhDoktBFc=";
+    hash = "sha256-m1Es8kKM7Mjv0mJAxUsXHqbGt3sxRaJ7jOto/s0jhQg=";
   };
 
-  patches = [
-    # Fix time-of-day-dependent failure in series_time validation.
-    (fetchpatch2 {
-      url = "https://github.com/ImagingDataCommons/highdicom/commit/e9e3f2514a74b0d4be736cff222c934ef66d67ff.patch?full_index=1";
-      hash = "sha256-1h9xmcezxuvHw54t4kLahDB62d0XHzEyrmHmPf6NW7M=";
-    })
-  ];
-
   build-system = [
     setuptools
   ];
@@ -77,7 +68,7 @@ buildPythonPackage rec {
   meta = {
     description = "High-level DICOM abstractions for Python";
     homepage = "https://highdicom.readthedocs.io";
-    changelog = "https://github.com/ImagingDataCommons/highdicom/releases/tag/v${version}";
+    changelog = "https://github.com/ImagingDataCommons/highdicom/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ bcdarwin ];
   };
