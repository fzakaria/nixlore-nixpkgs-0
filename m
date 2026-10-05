From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pytest-golden: migrate to finalAttrs
Date: Mon, 05 Oct 2026 01:56:39 +0000
Message-ID: <570349.patch.0f7a8d74a0cf@nixpkgs.nixlore.dev>
In-Reply-To: <570349@nixpkgs.nixlore.dev>
References: <570349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570349/commits/0f7a8d74a0cfeeef2e379013f2594a5821c1c62c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-golden/default.nix           | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-golden/default.nix b/pkgs/development/python-modules/pytest-golden/default.nix
index 2c09523cf1a5..1222c5875543 100644
--- a/pkgs/development/python-modules/pytest-golden/default.nix
+++ b/pkgs/development/python-modules/pytest-golden/default.nix
@@ -10,7 +10,7 @@
   testfixtures,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pytest-golden";
   version = "1.0.2";
   pyproject = true;
@@ -18,15 +18,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "oprypin";
     repo = "pytest-golden";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-E8H9HmTbWft5SDPUbuD9zRDRm7gHJsvWJfm9jznd1tY=";
   };
 
   pythonRelaxDeps = [ "testfixtures" ];
 
-  build-system = [
-    hatchling
-  ];
+  build-system = [ hatchling ];
 
   buildInputs = [ pytest ];
 
@@ -46,4 +44,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
