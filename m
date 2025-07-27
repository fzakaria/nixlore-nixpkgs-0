From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.webtest-aiohttp: add aiohttp to dependencies
Date: Sun, 27 Jul 2025 09:21:39 +0000
Message-ID: <428805.patch.e1391ef11b6b@nixpkgs.nixlore.dev>
In-Reply-To: <428805@nixpkgs.nixlore.dev>
References: <428805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428805/commits/e1391ef11b6b2b59162cca4498c74f54e60a34d5
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, this package fails to build with doCheck = false.
---
 pkgs/development/python-modules/webtest-aiohttp/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/webtest-aiohttp/default.nix b/pkgs/development/python-modules/webtest-aiohttp/default.nix
index 0f915980724c..101a8040cef8 100644
--- a/pkgs/development/python-modules/webtest-aiohttp/default.nix
+++ b/pkgs/development/python-modules/webtest-aiohttp/default.nix
@@ -38,10 +38,12 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  dependencies = [ webtest ];
+  dependencies = [
+    aiohttp
+    webtest
+  ];
 
   nativeCheckInputs = [
-    aiohttp
     pytest-aiohttp
     pytestCheckHook
   ];
