From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pypcode: migrate to finalAttrs
Date: Sat, 07 Mar 2026 09:06:55 +0000
Message-ID: <497495.patch.ae994145cac9@nixpkgs.nixlore.dev>
In-Reply-To: <497495@nixpkgs.nixlore.dev>
References: <497495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497495/commits/ae994145cac96c36df434de6cadea4edd5254a5a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pypcode/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pypcode/default.nix b/pkgs/development/python-modules/pypcode/default.nix
index 9d8c15e90905..ca01377ca14e 100644
--- a/pkgs/development/python-modules/pypcode/default.nix
+++ b/pkgs/development/python-modules/pypcode/default.nix
@@ -1,23 +1,23 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
-  pytestCheckHook,
   cmake,
-  setuptools,
+  fetchFromGitHub,
   nanobind,
   pytest-cov-stub,
+  pytestCheckHook,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pypcode";
   version = "3.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "angr";
-    repo = pname;
-    tag = "v${version}";
+    repo = "pypcode";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-m3Ee1n6TIbcihTwz1ihpn10gC1YsSlFO17Gj0QVya2A=";
   };
 
@@ -50,4 +50,4 @@ buildPythonPackage rec {
     ];
     maintainers = with lib.maintainers; [ feyorsh ];
   };
-}
+})
