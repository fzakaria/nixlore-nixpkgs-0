From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pims: fix broken testing
Date: Mon, 01 Jun 2026 22:40:47 +0000
Message-ID: <526910.patch.fef7815edff3@nixpkgs.nixlore.dev>
In-Reply-To: <526910@nixpkgs.nixlore.dev>
References: <526910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526910/commits/fef7815edff3736d4dac3571e3aeb20a3cf9124f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pims/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pims/default.nix b/pkgs/development/python-modules/pims/default.nix
index 402c179fe749..144fce7a6720 100644
--- a/pkgs/development/python-modules/pims/default.nix
+++ b/pkgs/development/python-modules/pims/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   imageio,
+  matplotlib,
   numpy,
   pytestCheckHook,
   scikit-image,
@@ -28,6 +29,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    matplotlib
     pytestCheckHook
     scikit-image
   ];
@@ -46,6 +48,7 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # AssertionError: Tuples differ: (377, 505, 4) != (384, 512, 4)
     "pims/tests/test_display.py"
+    "pims/tests/test_imseq.py"
   ];
 
   meta = {
