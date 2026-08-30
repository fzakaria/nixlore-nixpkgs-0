From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.contexter: modernize
Date: Sun, 30 Aug 2026 13:21:01 +0000
Message-ID: <558026.patch.04230aa49f5d@nixpkgs.nixlore.dev>
In-Reply-To: <558026@nixpkgs.nixlore.dev>
References: <558026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558026/commits/04230aa49f5d4d25f1789df8cf6f09879cc42b79
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/contexter/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/contexter/default.nix b/pkgs/development/python-modules/contexter/default.nix
index 3aa654174ec6..10420d3b4658 100644
--- a/pkgs/development/python-modules/contexter/default.nix
+++ b/pkgs/development/python-modules/contexter/default.nix
@@ -5,19 +5,23 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "contexter";
   version = "0.1.4";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "c730890b1a915051414a6350d8ea1cddca7d01d8f756badedb30b9bf305ea0a8";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-xzCJCxqRUFFBSmNQ2Ooc3cp9Adj3Vrre2zC5vzBeoKg=";
   };
 
   build-system = [ setuptools ];
 
+  pythonImportsCheck = [ "contexter" ];
+
   meta = {
     license = lib.licenses.mit;
   };
-}
+})
