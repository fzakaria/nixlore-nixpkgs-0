From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_python313Packages.vxi11:_disable_for_python_?= =?utf-8?q?=E2=89=A53.13?=
Date: Fri, 28 Nov 2025 16:09:38 +0000
Message-ID: <465971.patch.b59805c3fb9f@nixpkgs.nixlore.dev>
In-Reply-To: <465971@nixpkgs.nixlore.dev>
References: <465971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465971/commits/b59805c3fb9fe11cba70c6f58b08fe2ec8adfc5f
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package relies on xdrlib, a standard library module that was
deprecated since Python 3.11 and removed in 3.13.

https://docs.python.org/3.14/library/xdrlib.html
---
 pkgs/development/python-modules/vxi11/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/vxi11/default.nix b/pkgs/development/python-modules/vxi11/default.nix
index c7950914b3fd..b99b3e2505ea 100644
--- a/pkgs/development/python-modules/vxi11/default.nix
+++ b/pkgs/development/python-modules/vxi11/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  pythonAtLeast,
   fetchFromGitHub,
   pytestCheckHook,
   fetchpatch2,
@@ -11,6 +12,9 @@ buildPythonPackage rec {
   version = "0.9";
   format = "setuptools";
 
+  # vxi11 relies on xdrlib, which was removed in Python 3.13
+  disabled = pythonAtLeast "3.13";
+
   # no tests in PyPI tarball
   src = fetchFromGitHub {
     owner = "python-ivi";
