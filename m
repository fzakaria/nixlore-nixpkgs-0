From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.toonapi: modernize
Date: Sat, 15 Nov 2025 09:13:38 +0000
Message-ID: <461857.patch.ad2663a06e03@nixpkgs.nixlore.dev>
In-Reply-To: <461857@nixpkgs.nixlore.dev>
References: <461857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461857/commits/ad2663a06e03859ab6bc247258082e20db1b74b6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/toonapi/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/toonapi/default.nix b/pkgs/development/python-modules/toonapi/default.nix
index d2dcaa4897cb..1116c13fa734 100644
--- a/pkgs/development/python-modules/toonapi/default.nix
+++ b/pkgs/development/python-modules/toonapi/default.nix
@@ -4,16 +4,14 @@
   backoff,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
+  setuptools,
   yarl,
 }:
 
 buildPythonPackage rec {
   pname = "toonapi";
   version = "0.3.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.8";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "frenck";
@@ -22,7 +20,9 @@ buildPythonPackage rec {
     hash = "sha256-RaN9ppqJbTik1/vNX0/YLoBawrqjyQWU6+FLTspIxug=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     aiohttp
     backoff
     yarl
@@ -36,8 +36,8 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python client for the Quby ToonAPI";
     homepage = "https://github.com/frenck/python-toonapi";
-    changelog = "https://github.com/frenck/python-toonapi/releases/tag/v${version}";
-    license = with licenses; [ mit ];
+    changelog = "https://github.com/frenck/python-toonapi/releases/tag/${src.tag}";
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
 }
