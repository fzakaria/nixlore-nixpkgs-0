From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] python3Packages.colorspacious: modernize
Date: Tue, 09 Jun 2026 00:30:39 +0000
Message-ID: <529715.patch.dc55b8f30e9f@nixpkgs.nixlore.dev>
In-Reply-To: <529715@nixpkgs.nixlore.dev>
References: <529715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529715/commits/dc55b8f30e9ff07d65dc078c915f18ddce11782a
X-GitHub-Login: W1Z44RD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/colorspacious/default.nix         | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/colorspacious/default.nix b/pkgs/development/python-modules/colorspacious/default.nix
index c55dd2cb432a..a52c46e37bcd 100644
--- a/pkgs/development/python-modules/colorspacious/default.nix
+++ b/pkgs/development/python-modules/colorspacious/default.nix
@@ -6,24 +6,28 @@
   numpy,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "colorspacious";
   version = "1.1.2";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "065n24zbm9ymy2gvf03vx5cggk1258vcjdaw8jn9v26arpl7542y";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-XpBy6M3KiJ2sRFw1yTYqIsz3WOl7ALef8NWnuj4Rthg=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [ numpy ];
 
+  pythonImportsCheck = [ "colorspacious" ];
+
   meta = {
     homepage = "https://github.com/njsmith/colorspacious";
     description = "Powerful, accurate, and easy-to-use Python library for doing colorspace conversions";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
