From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] python3Packages.dill: 0.4.0 -> 0.4.0-unstable-2025-11-09
Date: Tue, 18 Nov 2025 01:10:32 +0000
Message-ID: <462746.patch.20f3082d0c4c@nixpkgs.nixlore.dev>
In-Reply-To: <462746@nixpkgs.nixlore.dev>
References: <462746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462746/commits/20f3082d0c4cbed7bb047f1e8ba822a0019fe5b6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/uqfoundation/dill/releases/tag/dill-0.4.0-unstable-2025-11-09
---
 pkgs/development/python-modules/dill/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/dill/default.nix b/pkgs/development/python-modules/dill/default.nix
index 03fc031da56e..3f1886dc61f6 100644
--- a/pkgs/development/python-modules/dill/default.nix
+++ b/pkgs/development/python-modules/dill/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   python,
-  pythonAtLeast,
   setuptools,
 
   # passthru tests
@@ -13,17 +12,14 @@
 
 buildPythonPackage rec {
   pname = "dill";
-  version = "0.4.0";
-  format = "pyproject";
-
-  # https://github.com/uqfoundation/dill/issues/586
-  disabled = pythonAtLeast "3.14";
+  version = "0.4.0-unstable-2025-11-09";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "uqfoundation";
     repo = "dill";
-    tag = version;
-    hash = "sha256-RIyWTeIkK5cS4Fh3TK48XLa/EU9Iwlvcml0CTs5+Uh8=";
+    rev = "d948ecd748772f2812361982ec1496da0cd47b53";
+    hash = "sha256-/A84BpZnwSwsEYqLL0Xdf8OjJtg1UMu6dig3QEN+n1A=";
   };
 
   nativeBuildInputs = [ setuptools ];
