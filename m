From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.numericalunits: disable on python 3.14
Date: Tue, 03 Feb 2026 14:55:44 +0000
Message-ID: <486579.patch.dc62a4e7733c@nixpkgs.nixlore.dev>
In-Reply-To: <486579@nixpkgs.nixlore.dev>
References: <486579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486579/commits/dc62a4e7733c61767ad360a0f6f023db707eba17
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numericalunits/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/numericalunits/default.nix b/pkgs/development/python-modules/numericalunits/default.nix
index 93d5e2b8e545..b58fcf9cba67 100644
--- a/pkgs/development/python-modules/numericalunits/default.nix
+++ b/pkgs/development/python-modules/numericalunits/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  pythonAtLeast,
   fetchFromGitHub,
   setuptools,
   pytestCheckHook,
@@ -11,6 +12,9 @@ buildPythonPackage (finalAttrs: {
   version = "1.26";
   pyproject = true;
 
+  # AttributeError: module 'ast' has no attribute 'Num'
+  disabled = pythonAtLeast "3.14";
+
   src = fetchFromGitHub {
     owner = "sbyrnes321";
     repo = "numericalunits";
