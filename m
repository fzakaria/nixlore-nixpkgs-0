From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] python3Packages.ics: 0.7.2 -> 0.7.3
Date: Sat, 21 Nov 2026 22:09:25 +0000
Message-ID: <591501.patch.cd9b28bb81e3@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/cd9b28bb81e3df987c95416c32a3e763c2938d45
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ics-py/ics-py/releases/tag/v0.7.3
---
 pkgs/development/python-modules/ics/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/ics/default.nix b/pkgs/development/python-modules/ics/default.nix
index 4822b92fb575..9a3680161271 100644
--- a/pkgs/development/python-modules/ics/default.nix
+++ b/pkgs/development/python-modules/ics/default.nix
@@ -7,34 +7,33 @@
   pytest-flakes,
   pytestCheckHook,
   setuptools,
+  six,
   tatsu,
 }:
 
 buildPythonPackage rec {
   pname = "ics";
-  version = "0.7.2";
+  version = "0.7.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ics-py";
     repo = "ics-py";
     tag = "v${version}";
-    hash = "sha256-hdtnET7YfSb85+TGwpwzoxOfxPT7VSj9eKSiV6AXUS8=";
+    hash = "sha256-pKjYUkaU1mYVdDdT/NCIKTF9KiWkK3cyiqNFZINbUmA=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.cfg \
-      --replace-fail "--pep8" ""
-  '';
-
   build-system = [ setuptools ];
 
   dependencies = [
     attrs
     arrow
+    six
     tatsu
   ];
 
+  pythonRelaxDeps = [ "tatsu" ];
+
   nativeCheckInputs = [
     pytest-flakes
     pytestCheckHook
