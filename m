From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.colorspacious: modernize
Date: Mon, 08 Jun 2026 12:54:46 +0000
Message-ID: <529516.patch.d3de44e62ee2@nixpkgs.nixlore.dev>
In-Reply-To: <529516@nixpkgs.nixlore.dev>
References: <529516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529516/commits/d3de44e62ee21ac2764314665b548f3b9b39d968
X-GitHub-Login: MiniHarinn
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
