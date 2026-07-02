From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.setuptools-lint: modernize
Date: Thu, 02 Jul 2026 17:08:12 +0000
Message-ID: <537875.patch.5518fd222136@nixpkgs.nixlore.dev>
In-Reply-To: <537875@nixpkgs.nixlore.dev>
References: <537875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537875/commits/5518fd2221360a7eaad276e5069c357f91ec45d2
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/setuptools-lint/default.nix      | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools-lint/default.nix b/pkgs/development/python-modules/setuptools-lint/default.nix
index 4e0137cf2d95..1672d68b2333 100644
--- a/pkgs/development/python-modules/setuptools-lint/default.nix
+++ b/pkgs/development/python-modules/setuptools-lint/default.nix
@@ -6,24 +6,29 @@
   pylint,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "setuptools-lint";
   version = "0.6.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "16a1ac5n7k7sx15cnk03gw3fmslab3a7m74dc45rgpldgiff3577";
+    pname = "setuptools-lint";
+    inherit (finalAttrs) version;
+    hash = "sha256-55ThXHyN3pcLYY2cetRYiurqBn8DTMtK6PrMYwtTQZk=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [ pylint ];
 
+  pythonImportsCheck = [ "setuptools_lint" ];
+
   meta = {
     description = "Package to expose pylint as a lint command into setup.py";
     homepage = "https://github.com/johnnoone/setuptools-pylint";
     license = lib.licenses.bsdOriginal;
     maintainers = with lib.maintainers; [ nickhu ];
   };
-}
+})
