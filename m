From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.latexify-py: disable for python 3.14+
Date: Fri, 06 Mar 2026 21:16:23 +0000
Message-ID: <497362.patch.6b1aadc9627d@nixpkgs.nixlore.dev>
In-Reply-To: <497362@nixpkgs.nixlore.dev>
References: <497362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497362/commits/6b1aadc9627deae7d361d25e202c265c0ced4d31
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AttributeError: module 'ast' has no attribute 'Num'

https://docs.python.org/3/whatsnew/3.14.html#id9
---
 pkgs/development/python-modules/latexify-py/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/latexify-py/default.nix b/pkgs/development/python-modules/latexify-py/default.nix
index 2172e59dc39d..c647d7159e59 100644
--- a/pkgs/development/python-modules/latexify-py/default.nix
+++ b/pkgs/development/python-modules/latexify-py/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  pythonAtLeast,
   dill,
   fetchFromGitHub,
   hatchling,
@@ -12,6 +13,10 @@ buildPythonPackage rec {
   version = "0.4.4";
   pyproject = true;
 
+  # AttributeError: module 'ast' has no attribute 'Num'
+  # https://docs.python.org/3/whatsnew/3.14.html#id9
+  disabled = pythonAtLeast "3.14";
+
   src = fetchFromGitHub {
     owner = "google";
     repo = "latexify_py";
