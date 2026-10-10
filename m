From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plum-py: disable for python 3.14+
Date: Sat, 10 Oct 2026 13:15:19 +0000
Message-ID: <572484.patch.b4ca67cc9543@nixpkgs.nixlore.dev>
In-Reply-To: <572484@nixpkgs.nixlore.dev>
References: <572484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572484/commits/b4ca67cc9543b527e568a2af66bd10c2bf98a919
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package never built with Python 3.14. Some tests are failing due to
diverging generated Python code.

Hydra: https://hydra.nixos.org/job/nixpkgs/unstable/python314Packages.plum-py.x86_64-linux
---
 pkgs/development/python-modules/plum-py/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/plum-py/default.nix b/pkgs/development/python-modules/plum-py/default.nix
index 44a48355705f..cdbce6711020 100644
--- a/pkgs/development/python-modules/plum-py/default.nix
+++ b/pkgs/development/python-modules/plum-py/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   fetchFromGitLab,
   pytestCheckHook,
+  pythonAtLeast,
 }:
 
 buildPythonPackage rec {
@@ -11,6 +12,10 @@ buildPythonPackage rec {
   version = "0.8.7";
   format = "setuptools";
 
+  # This package never built with Python 3.14.
+  # Some tests are failing due to diverging generated Python code.
+  disabled = pythonAtLeast "3.14";
+
   src = fetchFromGitLab {
     owner = "dangass";
     repo = "plum";
