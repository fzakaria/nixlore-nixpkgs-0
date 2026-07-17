From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cligj: modernize
Date: Fri, 17 Jul 2026 09:41:31 +0000
Message-ID: <542887.patch.19a30d79d8d7@nixpkgs.nixlore.dev>
In-Reply-To: <542887@nixpkgs.nixlore.dev>
References: <542887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542887/commits/19a30d79d8d7d180f4bcffe9693687d3f93f4a47
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cligj/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cligj/default.nix b/pkgs/development/python-modules/cligj/default.nix
index 3fd33c9e64b1..69231498e0b1 100644
--- a/pkgs/development/python-modules/cligj/default.nix
+++ b/pkgs/development/python-modules/cligj/default.nix
@@ -7,15 +7,17 @@
   pytest,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cligj";
   version = "0.7.2";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "mapbox";
     repo = "cligj";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-0f9+I6ozX93Vn0l7+WR0mpddDZymJQ3+Krovt6co22Y=";
   };
 
@@ -31,10 +33,12 @@ buildPythonPackage rec {
     pytest tests
   '';
 
+  pythonImportsCheck = [ "cligj" ];
+
   meta = {
     description = "Click params for command line interfaces to GeoJSON";
     homepage = "https://github.com/mapbox/cligj";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
-}
+})
