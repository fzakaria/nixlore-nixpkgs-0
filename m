From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] python3Packages.readme-renderer: 44.0 -> 45.0
Date: Sun, 23 Aug 2026 23:51:31 +0000
Message-ID: <555900.patch.ed06a13e3965@nixpkgs.nixlore.dev>
In-Reply-To: <555900@nixpkgs.nixlore.dev>
References: <555900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555900/commits/ed06a13e39657b3f60efa8650f020547eb006f15
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pypa/readme_renderer/releases/tag/45.0
---
 .../readme-renderer/default.nix               | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/readme-renderer/default.nix b/pkgs/development/python-modules/readme-renderer/default.nix
index 3f47dcae195e..76d0ad206099 100644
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
