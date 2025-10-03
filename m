From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.ovoenergy: 2.0.1 -> 3.0.2
Date: Fri, 03 Oct 2025 06:22:23 +0000
Message-ID: <448153.patch.d4df1ee26c14@nixpkgs.nixlore.dev>
In-Reply-To: <448153@nixpkgs.nixlore.dev>
References: <448153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448153/commits/d4df1ee26c1410ff75133fd495cff0f0408f1fdc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/timmo001/ovoenergy/releases/tag/3.0.2
---
 .../python-modules/ovoenergy/default.nix           | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/ovoenergy/default.nix b/pkgs/development/python-modules/ovoenergy/default.nix
index c7ae4e2cb65d..13ade4e3f38d 100644
--- a/pkgs/development/python-modules/ovoenergy/default.nix
+++ b/pkgs/development/python-modules/ovoenergy/default.nix
@@ -5,30 +5,23 @@
   click,
   fetchFromGitHub,
   incremental,
-  pythonOlder,
   setuptools,
+  pyjwt,
   typer,
 }:
 
 buildPythonPackage rec {
   pname = "ovoenergy";
-  version = "2.0.1";
+  version = "3.0.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.11";
-
   src = fetchFromGitHub {
     owner = "timmo001";
     repo = "ovoenergy";
     tag = version;
-    hash = "sha256-7SXnOyvBsBPQ+4tC6pcEXGtcLdqKjzlB2xDZmw/uWcM=";
+    hash = "sha256-oWJxpiC83C/ghs/Ik8+DrPWtP/j5jWEZ3+9Nqg4ARKU=";
   };
 
-  postPatch = ''
-    substituteInPlace requirements_setup.txt \
-      --replace-fail "==" ">="
-  '';
-
   build-system = [
     incremental
     setuptools
@@ -39,6 +32,7 @@ buildPythonPackage rec {
   dependencies = [
     aiohttp
     click
+    pyjwt
     typer
   ];
 
