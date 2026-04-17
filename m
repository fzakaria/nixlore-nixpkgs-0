From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.timetagger: adopt xdg compliant patch
Date: Fri, 17 Apr 2026 11:29:07 +0000
Message-ID: <510860.patch.d6f39cd2eb16@nixpkgs.nixlore.dev>
In-Reply-To: <510860@nixpkgs.nixlore.dev>
References: <510860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510860/commits/d6f39cd2eb1682a522e563ca0d2c4b780dffcc4d
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../development/python-modules/timetagger/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/timetagger/default.nix b/pkgs/development/python-modules/timetagger/default.nix
index 5c6e5cc94480..8e1ba82c1710 100644
--- a/pkgs/development/python-modules/timetagger/default.nix
+++ b/pkgs/development/python-modules/timetagger/default.nix
@@ -4,11 +4,13 @@
   bcrypt,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   iptools,
   itemdb,
   jinja2,
   markdown,
   nodejs,
+  platformdirs,
   pscript,
   pyjwt,
   pytestCheckHook,
@@ -31,6 +33,14 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-X82Ai6E844deRGs6KcJATEid3X6IlDq4+LCEU4lc4hM=";
   };
 
+  patches = [
+    # PR https://github.com/almarklein/timetagger/pull/605
+    (fetchpatch {
+      url = "https://github.com/almarklein/timetagger/commit/8221a2a84e83c927c439379c256c53cc74efddb2.patch?full_index=1";
+      hash = "sha256-raeiGJCCE+0q6Pu4srYs8HRgDYwzkFGsf62sow7YMeM=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -40,6 +50,7 @@ buildPythonPackage (finalAttrs: {
     itemdb
     jinja2
     markdown
+    platformdirs
     pscript
     pyjwt
     uvicorn
