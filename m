From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] python3Packages.pytest-dependency: 0.6.0 -> 0.6.1
Date: Mon, 13 Jul 2026 09:37:02 +0000
Message-ID: <541370.patch.9fdea88be8e0@nixpkgs.nixlore.dev>
In-Reply-To: <541370@nixpkgs.nixlore.dev>
References: <541370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541370/commits/9fdea88be8e0a7e6135b670ebcbb3b1a0984a750
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/RKrahl/pytest-dependency/blob/0.6.1/CHANGES.rst
---
 .../pytest-dependency/default.nix               | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-dependency/default.nix b/pkgs/development/python-modules/pytest-dependency/default.nix
index 11738b230adc..6e998302e0d1 100644
--- a/pkgs/development/python-modules/pytest-dependency/default.nix
+++ b/pkgs/development/python-modules/pytest-dependency/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   pytest,
   pytestCheckHook,
   setuptools,
@@ -9,14 +9,21 @@
 
 buildPythonPackage rec {
   pname = "pytest-dependency";
-  version = "0.6.0";
+  version = "0.6.1";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-k0sOajnZWZUGLBk/fq7tio/6Bv8bzvS2Kw3HSnCLrME=";
+  src = fetchFromGitHub {
+    owner = "RKrahl";
+    repo = "pytest-dependency";
+    tag = version;
+    hash = "sha256-1tAikpdCLJMmylIbd1zQ45Bq+95O5cDQxNGwe3XpZuw=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "UNKNOWN" "${version}"
+  '';
+
   nativeBuildInputs = [ setuptools ];
 
   buildInputs = [ pytest ];
