From: "znaniye" <zn4niye@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openfreebuds: relax all deps, add tests
Date: Tue, 18 Nov 2025 15:49:53 +0000
Message-ID: <462925.patch.63cf11f9969f@nixpkgs.nixlore.dev>
In-Reply-To: <462925@nixpkgs.nixlore.dev>
References: <462925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462925/commits/63cf11f9969f798e7dd9ad0ab2f7593c129e3d7b
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Set pythonRelaxDeps to true
- Add upstream test suite (battery, config, gestures, low_latency, event_bus)
---
 pkgs/by-name/op/openfreebuds/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openfreebuds/package.nix b/pkgs/by-name/op/openfreebuds/package.nix
index 54ef895ed4dc..f8c259042295 100644
--- a/pkgs/by-name/op/openfreebuds/package.nix
+++ b/pkgs/by-name/op/openfreebuds/package.nix
@@ -19,7 +19,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pyproject = true;
 
-  pythonRelaxDeps = [ "psutil" ];
+  pythonRelaxDeps = true;
 
   build-system = with python3Packages; [
     pdm-backend
@@ -33,6 +33,16 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   buildInputs = [ qt6.qtbase ];
 
+  nativeCheckInputs = with python3Packages; [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [
+    "openfreebuds/driver/huawei/test/"
+    "openfreebuds/test/test_event_bus.py"
+  ];
+
   dependencies = with python3Packages; [
     aiocmd
     aiohttp
