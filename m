From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] python3Packages.av: 14.1.0 -> 15.1.0
Date: Thu, 11 Sep 2025 16:38:42 +0000
Message-ID: <442086.patch.172e0498b4e2@nixpkgs.nixlore.dev>
In-Reply-To: <442086@nixpkgs.nixlore.dev>
References: <442086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442086/commits/172e0498b4e25201c8d7c8e74e1b04c5f6ac2115
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PyAV-Org/PyAV/compare/v14.1.0...v15.1.0

Changelog: https://github.com/PyAV-Org/PyAV/blob/v15.1.0/CHANGELOG.rst
---
 .../development/python-modules/av/default.nix | 34 +++++++++++++------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/av/default.nix b/pkgs/development/python-modules/av/default.nix
index f123d3ccdd50..d980d073c9df 100644
--- a/pkgs/development/python-modules/av/default.nix
+++ b/pkgs/development/python-modules/av/default.nix
@@ -2,31 +2,37 @@
   lib,
   stdenv,
   buildPythonPackage,
-  cython,
   fetchFromGitHub,
+
+  # build-system
+  cython,
+  setuptools,
+
+  # nativeBuildInputs
+  pkg-config,
+
+  # buildInputs
+  ffmpeg-headless,
+
+  # dependencies
+
   fetchurl,
   linkFarm,
-  ffmpeg-headless,
   numpy,
   pillow,
-  pkg-config,
   pytestCheckHook,
-  pythonOlder,
-  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "av";
-  version = "14.1.0";
+  version = "15.1.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "PyAV-Org";
     repo = "PyAV";
     tag = "v${version}";
-    hash = "sha256-GYdt6KMMmDSyby447MbShL2GbrH8R1UuOeiVlztGuS4=";
+    hash = "sha256-VeF6Sti1Ide2LchiCuPut/bdbJUv+5eTH2q0YMcniyA=";
   };
 
   build-system = [
@@ -38,6 +44,12 @@ buildPythonPackage rec {
 
   buildInputs = [ ffmpeg-headless ];
 
+  env = {
+    # If not, setup.py fails with:
+    # ValueError: You are not using a virtual environment
+    GITHUB_ACTIONS = "true";
+  };
+
   preCheck =
     let
       # Update with `./update-test-samples.bash` if necessary.
@@ -87,12 +99,12 @@ buildPythonPackage rec {
     "av.video"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Pythonic bindings for FFmpeg";
     mainProgram = "pyav";
     homepage = "https://github.com/PyAV-Org/PyAV";
     changelog = "https://github.com/PyAV-Org/PyAV/blob/v${version}/CHANGELOG.rst";
-    license = licenses.bsd2;
+    license = lib.licenses.bsd2;
     maintainers = [ ];
   };
 }
