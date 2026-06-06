From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bcf: migrate to pyproject
Date: Sat, 06 Jun 2026 08:40:37 +0000
Message-ID: <528714.patch.96ecb4aaaa39@nixpkgs.nixlore.dev>
In-Reply-To: <528714@nixpkgs.nixlore.dev>
References: <528714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528714/commits/96ecb4aaaa399978031c13c5d381c75c63f02b81
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bcf/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bcf/default.nix b/pkgs/development/python-modules/bcf/default.nix
index 4bd204a4df28..8c043e091983 100644
--- a/pkgs/development/python-modules/bcf/default.nix
+++ b/pkgs/development/python-modules/bcf/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   appdirs,
   click,
   colorama,
@@ -16,7 +17,7 @@
 buildPythonPackage rec {
   pname = "bcf";
   version = "1.9.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hardwario";
@@ -25,12 +26,14 @@ buildPythonPackage rec {
     sha256 = "sha256-xKggVEN3O0umDEt358xc+79/SEVm2peMjfFHGTppTEo=";
   };
 
+  build-system = [ setuptools ];
+
   postPatch = ''
     sed -ri 's/@@VERSION@@/${version}/g' \
       bcf/__init__.py setup.py
   '';
 
-  propagatedBuildInputs = [
+  dependencies = [
     appdirs
     click
     colorama
