From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.crccheck: modernize
Date: Sat, 22 Nov 2025 19:17:51 +0000
Message-ID: <464075.patch.7e1cb4be2f3e@nixpkgs.nixlore.dev>
In-Reply-To: <464075@nixpkgs.nixlore.dev>
References: <464075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464075/commits/7e1cb4be2f3e84d9499e22b08dd37daa8803a564
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crccheck/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/crccheck/default.nix b/pkgs/development/python-modules/crccheck/default.nix
index b822ef875f06..25f90363c517 100644
--- a/pkgs/development/python-modules/crccheck/default.nix
+++ b/pkgs/development/python-modules/crccheck/default.nix
@@ -7,12 +7,9 @@
   setuptools-scm,
 }:
 
-let
+buildPythonPackage rec {
   pname = "crccheck";
   version = "1.3.1";
-in
-buildPythonPackage {
-  inherit pname version;
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -29,9 +26,12 @@ buildPythonPackage {
 
   nativeCheckInputs = [ unittestCheckHook ];
 
+  pythonImportsCheck = [ "crccheck" ];
+
   meta = with lib; {
     description = "Python library for CRCs and checksums";
     homepage = "https://github.com/MartinScharrer/crccheck";
+    changelog = "https://github.com/MartinScharrer/crccheck/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = [ ];
     platforms = platforms.linux;
