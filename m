From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.eve: modernize
Date: Sat, 06 Dec 2025 07:14:41 +0000
Message-ID: <468348.patch.2108e161d131@nixpkgs.nixlore.dev>
In-Reply-To: <468348@nixpkgs.nixlore.dev>
References: <468348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468348/commits/2108e161d131a4cbf3bb2f14278ed6a231359ba0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/eve/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/eve/default.nix b/pkgs/development/python-modules/eve/default.nix
index e3655990aa0a..8e1157597db2 100644
--- a/pkgs/development/python-modules/eve/default.nix
+++ b/pkgs/development/python-modules/eve/default.nix
@@ -6,7 +6,6 @@
   fetchFromGitHub,
   flask,
   pymongo,
-  pythonOlder,
   setuptools,
   simplejson,
 }:
@@ -16,8 +15,6 @@ buildPythonPackage rec {
   version = "2.2.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "pyeve";
     repo = "eve";
@@ -29,7 +26,7 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     cerberus
     events
     flask
@@ -45,7 +42,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Open source Python REST API framework designed for human beings";
     homepage = "https://python-eve.org/";
-    changelog = "https://github.com/pyeve/eve/blob/v${version}/CHANGES.rst";
+    changelog = "https://github.com/pyeve/eve/blob/${src.tag}/CHANGES.rst";
     license = licenses.bsd3;
     maintainers = [ ];
   };
