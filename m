From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.tuya-device-sharing-sdk: modernize
Date: Wed, 07 Jan 2026 12:44:50 +0000
Message-ID: <477729.patch.2cb9393cb545@nixpkgs.nixlore.dev>
In-Reply-To: <477729@nixpkgs.nixlore.dev>
References: <477729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477729/commits/2cb9393cb54504eae14cecf267e9bff817af6a42
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- migrate to finalAttrs
- add pythonImportsCheck
- add changelog to meta
---
 .../tuya-device-sharing-sdk/default.nix       | 28 +++++++++----------
 1 file changed, 13 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix b/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix
index 7c823715beb5..c89f11ded901 100644
--- a/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix
+++ b/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix
@@ -1,44 +1,42 @@
 {
   lib,
   buildPythonPackage,
+  cryptography,
   fetchFromGitHub,
-  setuptools,
-  requests,
   paho-mqtt,
-  cryptography,
+  requests,
+  setuptools,
 }:
-let
+
+buildPythonPackage (finalAttrs: {
   pname = "tuya-device-sharing-sdk";
   version = "0.2.8";
-in
-buildPythonPackage {
-  inherit pname version;
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tuya";
     repo = "tuya-device-sharing-sdk";
-    # no tags on GitHub: https://github.com/tuya/tuya-device-sharing-sdk/issues/2
-    # no sdist on PyPI: https://github.com/tuya/tuya-device-sharing-sdk/issues/41
-    # check the dev branch for new changes
-    rev = "86c0510e7229b9cf41b2bae57f3557a4d83c1928";
-    hash = "sha256-nL7lr6HC+YpvmAdTnR6hzzn+9MEgzHkyzZuwjzsFHV0=";
+    tag = finalAttrs.version;
+    hash = "sha256-uD2Lzs08i/01iEksXpYRGB2lU7I15sQrJLfJZ93+oeY=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
-    requests
-    paho-mqtt
     cryptography
+    paho-mqtt
+    requests
   ];
 
   doCheck = false; # no tests
 
+  pythonImportsCheck = [ "tuya_sharing" ];
+
   meta = {
     description = "Tuya Device Sharing SDK";
     homepage = "https://github.com/tuya/tuya-device-sharing-sdk";
+    changelog = "https://github.com/tuya/tuya-device-sharing-sdk/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ aciceri ];
   };
-}
+})
