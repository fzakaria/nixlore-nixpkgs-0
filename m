From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.willow: 1.11.0 -> 1.12.0, update dependencies to mirror pyproject.toml
Date: Fri, 31 Oct 2025 21:45:15 +0000
Message-ID: <457359.patch.d48b9acf0bb1@nixpkgs.nixlore.dev>
In-Reply-To: <457359@nixpkgs.nixlore.dev>
References: <457359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457359/commits/d48b9acf0bb1bf8b2946b0e6d0ec5a8354ec8b43
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: dotlambda <github@dotlambda.de>
---
 pkgs/development/python-modules/willow/default.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/willow/default.nix b/pkgs/development/python-modules/willow/default.nix
index ab76e36017cf..8794b805adc5 100644
--- a/pkgs/development/python-modules/willow/default.nix
+++ b/pkgs/development/python-modules/willow/default.nix
@@ -5,7 +5,6 @@
   fetchFromGitHub,
   filetype,
   flit-core,
-  numpy,
   opencv4,
   pillow-heif,
   pillow,
@@ -16,16 +15,14 @@
 
 buildPythonPackage rec {
   pname = "willow";
-  version = "1.11.0";
+  version = "1.12.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "wagtail";
     repo = "Willow";
     tag = "v${version}";
-    hash = "sha256-7aVLPSspwQRWQ+aNYbKkOBzwc7uoVzQvAG8vezp8QZY=";
+    hash = "sha256-vboQwOEDRdbwmLT2EW1iF98ZuyzEzlrP2k2ZcvVKjFE=";
   };
 
   build-system = [ flit-core ];
@@ -36,17 +33,16 @@ buildPythonPackage rec {
   ];
 
   optional-dependencies = {
+    wand = [ wand ];
+    pillow = [ pillow ];
     heif = [ pillow-heif ];
   };
 
   nativeCheckInputs = [
-    numpy
     opencv4
     pytestCheckHook
-    pillow
-    wand
   ]
-  ++ optional-dependencies.heif;
+  ++ lib.concatAttrValues optional-dependencies;
 
   meta = {
     description = "Python image library that sits on top of Pillow, Wand and OpenCV";
