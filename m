From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.crayons: modernize
Date: Wed, 09 Sep 2026 11:42:30 +0000
Message-ID: <561577.patch.052b95b79204@nixpkgs.nixlore.dev>
In-Reply-To: <561577@nixpkgs.nixlore.dev>
References: <561577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561577/commits/052b95b792040d679e870471a2f60c19190892c1
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crayons/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/crayons/default.nix b/pkgs/development/python-modules/crayons/default.nix
index 5c33368c3997..70c9181836a8 100644
--- a/pkgs/development/python-modules/crayons/default.nix
+++ b/pkgs/development/python-modules/crayons/default.nix
@@ -6,23 +6,27 @@
   colorama,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "crayons";
   version = "0.4.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "bd33b7547800f2cfbd26b38431f9e64b487a7de74a947b0fafc89b45a601813f";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-vTO3VHgA8s+9JrOEMfnmS0h6fedKlHsPr8ibRaYBgT8=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [ colorama ];
 
+  pythonImportsCheck = [ "crayons" ];
+
   meta = {
     description = "TextUI colors for Python";
     homepage = "https://github.com/kennethreitz/crayons";
     license = lib.licenses.mit;
   };
-}
+})
