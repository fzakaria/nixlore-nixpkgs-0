From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] python3Packages.hap-python: 5.0.0 -> 5.2.0
Date: Thu, 03 Dec 2026 01:24:59 +0000
Message-ID: <596878.patch.b5e4c5ea46bc@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/b5e4c5ea46bc99b7598d877c010a5d48e3c80d58
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ikalchev/HAP-python/compare/5.0.0...v5.2.0

Changelog: https://github.com/ikalchev/HAP-python/blob/v5.2.0/CHANGELOG.md
---
 .../python-modules/hap-python/default.nix     | 30 +++++++++++--------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/hap-python/default.nix b/pkgs/development/python-modules/hap-python/default.nix
index 54e5514dc137..34daa53794b0 100644
--- a/pkgs/development/python-modules/hap-python/default.nix
+++ b/pkgs/development/python-modules/hap-python/default.nix
@@ -6,7 +6,10 @@
   cryptography,
   fetchFromGitHub,
   h11,
+  ifaddr,
   orjson,
+  pylibsrtp,
+  pyopenssl,
   pyqrcode,
   pytest-asyncio,
   pytest-timeout,
@@ -18,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hap-python";
-  version = "5.0.0";
+  version = "5.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ikalchev";
     repo = "HAP-python";
-    tag = finalAttrs.version;
-    hash = "sha256-+EhxoO5X/ANGh008WE0sJeBsu8SRnuds3hXGxNWpKnk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZCsiTps8fjVGV4tRUIN4Ue+opB4B0mRgvmvmm1CzOHQ=";
   };
 
   build-system = [ setuptools ];
@@ -35,13 +38,21 @@ buildPythonPackage (finalAttrs: {
     cryptography
     h11
     orjson
+    pylibsrtp
     zeroconf
   ];
 
-  optional-dependencies.QRCode = [
-    base36
-    pyqrcode
-  ];
+  optional-dependencies = {
+    QRCode = [
+      base36
+      pyqrcode
+    ];
+    Talkback = [ ];
+    WebRTC = [
+      ifaddr
+      pyopenssl
+    ];
+  };
 
   nativeCheckInputs = [
     pytest-asyncio
@@ -52,11 +63,6 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "pyhap" ];
 
-  disabledTests = lib.optionals (pythonAtLeast "3.14") [
-    # https://github.com/ikalchev/HAP-python/issues/490
-    "test_start_from_sync"
-  ];
-
   meta = {
     description = "HomeKit Accessory Protocol implementation";
     homepage = "https://github.com/ikalchev/HAP-python";
