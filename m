From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bcg: migrate to pyproject
Date: Sat, 06 Jun 2026 08:41:33 +0000
Message-ID: <528715.patch.eee0b2bf3bdc@nixpkgs.nixlore.dev>
In-Reply-To: <528715@nixpkgs.nixlore.dev>
References: <528715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528715/commits/eee0b2bf3bdc42d2bbd70aa4b28bdadb44bf6ca1
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bcg/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bcg/default.nix b/pkgs/development/python-modules/bcg/default.nix
index 5932cbb898b0..c459c895cdfd 100644
--- a/pkgs/development/python-modules/bcg/default.nix
+++ b/pkgs/development/python-modules/bcg/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch,
+  setuptools,
   appdirs,
   click,
   click-log,
@@ -16,7 +17,7 @@
 buildPythonPackage rec {
   pname = "bcg";
   version = "1.17.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hardwario";
@@ -38,7 +39,9 @@ buildPythonPackage rec {
       bcg/__init__.py setup.py
   '';
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     appdirs
     click
     click-log
