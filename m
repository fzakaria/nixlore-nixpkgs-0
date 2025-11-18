From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.blackjax: 1.2.5 -> 1.3
Date: Tue, 18 Nov 2025 17:02:40 +0000
Message-ID: <462940.patch.fd370201a1ef@nixpkgs.nixlore.dev>
In-Reply-To: <462940@nixpkgs.nixlore.dev>
References: <462940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462940/commits/fd370201a1ef4351133f5e23af0fedd797bdc1da
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/blackjax-devs/blackjax/compare/1.2.5...1.3

Changelog: https://github.com/blackjax-devs/blackjax/releases/tag/1.3
---
 .../python-modules/blackjax/default.nix          | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/blackjax/default.nix b/pkgs/development/python-modules/blackjax/default.nix
index e10d406aed7f..ea1e0aa9fae1 100644
--- a/pkgs/development/python-modules/blackjax/default.nix
+++ b/pkgs/development/python-modules/blackjax/default.nix
@@ -17,24 +17,25 @@
   # checks
   pytestCheckHook,
   pytest-xdist,
-
-  stdenv,
 }:
 
 buildPythonPackage rec {
   pname = "blackjax";
-  version = "1.2.5";
+  version = "1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "blackjax-devs";
     repo = "blackjax";
     tag = version;
-    hash = "sha256-2GTjKjLIWFaluTjdWdUF9Iim973y81xv715xspghRZI=";
+    hash = "sha256-ystvPfIsnMFYkC+LNtcRQsI19i/y/905SnPSApM8v4E=";
   };
 
   build-system = [ setuptools-scm ];
 
+  pythonRelaxDeps = [
+    "jaxopt"
+  ];
   dependencies = [
     fastprogress
     jax
@@ -75,13 +76,6 @@ buildPythonPackage rec {
     "test_nuts__without_device"
     "test_nuts__without_jit"
     "test_smc_waste_free__with_jit"
-
-    # Numerical test (AssertionError)
-    # First report, when the failure was only happening on aarch64-linux:
-    # https://github.com/blackjax-devs/blackjax/issues/668
-    # Second report, when the test started happening on x86_64-linux too after Jax was updated to 0.7.0
-    # https://github.com/blackjax-devs/blackjax/issues/795
-    "test_chees_adaptation"
   ];
 
   pythonImportsCheck = [ "blackjax" ];
