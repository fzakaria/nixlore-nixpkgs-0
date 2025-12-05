From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.hstspreload: modernze
Date: Fri, 05 Dec 2025 16:51:59 +0000
Message-ID: <468170.patch.133505370fb7@nixpkgs.nixlore.dev>
In-Reply-To: <468170@nixpkgs.nixlore.dev>
References: <468170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468170/commits/133505370fb7d287e6f615094b2298f2b3e98b0c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hstspreload/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/hstspreload/default.nix b/pkgs/development/python-modules/hstspreload/default.nix
index 41a72ac756f2..1db18fe05203 100644
--- a/pkgs/development/python-modules/hstspreload/default.nix
+++ b/pkgs/development/python-modules/hstspreload/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   setuptools,
 }:
 
@@ -11,8 +10,6 @@ buildPythonPackage rec {
   version = "2025.12.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "sethmlarson";
     repo = "hstspreload";
@@ -28,7 +25,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "hstspreload" ];
 
   meta = with lib; {
-    description = "Chromium HSTS Preload list as a Python package and updated daily";
+    description = "Chromium HSTS Preload list";
     homepage = "https://github.com/sethmlarson/hstspreload";
     license = licenses.bsd3;
     maintainers = [ ];
