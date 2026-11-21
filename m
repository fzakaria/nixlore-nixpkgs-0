From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] python315Packages.dissect-cstruct: disable
Date: Sat, 21 Nov 2026 22:08:33 +0000
Message-ID: <591501.patch.51da7ab349c5@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/51da7ab349c51a7a5b193d3ec8b22f4b65b5b225
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are failing, indicating lack of compatibility.
---
 pkgs/development/python-modules/dissect-cstruct/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/dissect-cstruct/default.nix b/pkgs/development/python-modules/dissect-cstruct/default.nix
index 955dfd829c71..dd5d4d490629 100644
--- a/pkgs/development/python-modules/dissect-cstruct/default.nix
+++ b/pkgs/development/python-modules/dissect-cstruct/default.nix
@@ -5,6 +5,7 @@
   setuptools,
   setuptools-scm,
   pytestCheckHook,
+  pythonAtLeast,
 }:
 
 buildPythonPackage rec {
@@ -12,6 +13,8 @@ buildPythonPackage rec {
   version = "4.7";
   pyproject = true;
 
+  disabled = pythonAtLeast "3.15";
+
   src = fetchFromGitHub {
     owner = "fox-it";
     repo = "dissect.cstruct";
