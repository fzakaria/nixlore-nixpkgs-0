From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pyleri: 1.4.3 -> 1.5.0
Date: Fri, 14 Nov 2025 21:50:31 +0000
Message-ID: <461717.patch.67190d47f434@nixpkgs.nixlore.dev>
In-Reply-To: <461717@nixpkgs.nixlore.dev>
References: <461717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461717/commits/67190d47f4346391a111b61d0704850448ecf342
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/cesbit/pyleri/releases/tag/v1.5.0
---
 pkgs/development/python-modules/pyleri/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pyleri/default.nix b/pkgs/development/python-modules/pyleri/default.nix
index 75e798a8ed4e..f1f5368be5b2 100644
--- a/pkgs/development/python-modules/pyleri/default.nix
+++ b/pkgs/development/python-modules/pyleri/default.nix
@@ -2,22 +2,19 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   unittestCheckHook,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pyleri";
-  version = "1.4.3";
+  version = "1.5.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "cesbit";
     repo = "pyleri";
-    tag = version;
+    tag = "v${version}";
     hash = "sha256-4t+6wtYzJbmL0TB/OXr89uZ2s8DeGlUdWwHd4YPsCW0=";
   };
 
@@ -30,7 +27,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Module to parse SiriDB";
     homepage = "https://github.com/cesbit/pyleri";
-    changelog = "https://github.com/cesbit/pyleri/releases/tag/${version}";
+    changelog = "https://github.com/cesbit/pyleri/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
