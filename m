From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.tuya-device-sharing-sdk: 0.2.4 -> 0.2.5
Date: Sun, 09 Nov 2025 02:05:02 +0000
Message-ID: <459941.patch.fe2a7f9f1a50@nixpkgs.nixlore.dev>
In-Reply-To: <459941@nixpkgs.nixlore.dev>
References: <459941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459941/commits/fe2a7f9f1a504b13a29357b4dd24ce463214d436
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tuya/tuya-device-sharing-sdk/compare/e29d52f65e0db5f64b0ea7064a177cf6a0c4d51e...b2156585daefa39fcd2feff964e9be53124697f1
---
 .../tuya-device-sharing-sdk/default.nix       | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix b/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix
index 733d0adffe24..a2d7027b1a45 100644
--- a/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix
+++ b/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
   requests,
   paho-mqtt,
@@ -9,22 +9,21 @@
 }:
 let
   pname = "tuya-device-sharing-sdk";
-  version = "0.2.4";
+  version = "0.2.5";
 in
 buildPythonPackage {
   inherit pname version;
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-4RwsuFg2ukvM0rplCZKJx85DbJTpJnhkCVDnfT4r4A8=";
+  src = fetchFromGitHub {
+    owner = "tuya";
+    repo = "tuya-device-sharing-sdk";
+    # no tags on GitHub: https://github.com/tuya/tuya-device-sharing-sdk/issues/2
+    # no sdist on PyPI: https://github.com/tuya/tuya-device-sharing-sdk/issues/41
+    rev = "b2156585daefa39fcd2feff964e9be53124697f1";
+    hash = "sha256-ypAS8tzO4Wyc8pVjSiGaNNl+2fkFNcC3Ftql3l2B8k8=";
   };
 
-  # workaround needed, upstream issue: https://github.com/tuya/tuya-device-sharing-sdk/issues/10
-  postPatch = ''
-    touch requirements.txt
-  '';
-
   build-system = [ setuptools ];
 
   dependencies = [
