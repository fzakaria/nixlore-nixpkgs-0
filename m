From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.readme-renderer: 44.0 -> 45.0
Date: Wed, 10 Jun 2026 16:41:19 +0000
Message-ID: <530423.patch.babfaabb8d80@nixpkgs.nixlore.dev>
In-Reply-To: <530423@nixpkgs.nixlore.dev>
References: <530423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530423/commits/babfaabb8d804dde57d07282ff57857c04e0eac6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pypa/readme_renderer/releases/tag/45.0
---
 .../readme-renderer/default.nix               | 21 +++----------------
 1 file changed, 3 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/readme-renderer/default.nix b/pkgs/development/python-modules/readme-renderer/default.nix
index 0132864c422c..76d0ad206099 100644
--- a/pkgs/development/python-modules/readme-renderer/default.nix
+++ b/pkgs/development/python-modules/readme-renderer/default.nix
@@ -4,7 +4,6 @@
   cmarkgfm,
   docutils,
   fetchPypi,
-  fetchpatch2,
   nh3,
   pygments,
   pytestCheckHook,
@@ -13,29 +12,15 @@
 
 buildPythonPackage rec {
   pname = "readme-renderer";
-  version = "44.0";
+  version = "45.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "readme_renderer";
     inherit version;
-    hash = "sha256-hxIDTqu/poBcrPFAK07rKnMCj3LRFm1vXLf5wEfF0eE=";
+    hash = "sha256-AwqPrHSQT4+6Ea0btpZOP3boltx+XnHxavGQyQVmltE=";
   };
 
-  patches = [
-    # https://github.com/pypa/readme_renderer/pull/325
-    (fetchpatch2 {
-      name = "pygment-2_19-compatibility.patch";
-      url = "https://github.com/pypa/readme_renderer/commit/04d5cfe76850192364eff344be7fe27730af8484.patch";
-      hash = "sha256-QBU3zL3DB8gYYwtKrIC8+H8798pU9Sz3T9e/Q/dXksw=";
-    })
-    (fetchpatch2 {
-      name = "docutils-0.22-compat.patch";
-      url = "https://github.com/pypa/readme_renderer/commit/d047a29755a204afca8873a6ecf30e686ccf6a27.patch";
-      hash = "sha256-GHTfRuOZr5c4mwu4s8K5IpvG1ZP1o/qd0U4H09BzhE8=";
-    })
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [
@@ -59,7 +44,7 @@ buildPythonPackage rec {
     description = "Python library for rendering readme descriptions";
     homepage = "https://github.com/pypa/readme_renderer";
     changelog = "https://github.com/pypa/readme_renderer/releases/tag/${version}";
-    license = with lib.licenses; [ asl20 ];
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
 }
