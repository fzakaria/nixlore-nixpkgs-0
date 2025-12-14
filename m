From: "dthelegend" <dthelegend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keyutils: use debian source as github source has disappeared
Date: Sun, 14 Dec 2025 23:38:51 +0000
Message-ID: <470874.patch.e274f088e62b@nixpkgs.nixlore.dev>
In-Reply-To: <470874@nixpkgs.nixlore.dev>
References: <470874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470874/commits/e274f088e62b1ee1cfabaf68cc5594d013029b9c
X-GitHub-Login: dthelegend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/keyutils/default.nix            | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/keyutils/default.nix b/pkgs/development/python-modules/keyutils/default.nix
index a2829d8613ef..50d30649b98a 100644
--- a/pkgs/development/python-modules/keyutils/default.nix
+++ b/pkgs/development/python-modules/keyutils/default.nix
@@ -2,22 +2,20 @@
   lib,
   buildPythonPackage,
   cython,
-  fetchFromGitHub,
+  fetchzip,
   keyutils,
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "keyutils";
   version = "0.6";
   format = "setuptools";
 
   # github version comes bundled with tests
-  src = fetchFromGitHub {
-    owner = "sassoftware";
-    repo = "python-keyutils";
-    rev = version;
-    sha256 = "0pfqfr5xqgsqkxzrmj8xl2glyl4nbq0irs0k6ik7iy3gd3mxf5g1";
+  src = fetchzip {
+    url = "http://deb.debian.org/debian/pool/main/p/python-keyutils/python-keyutils_0.6.orig.tar.gz";
+    hash = "sha256-/oL510Qi6ryugCuqx8/jPQGYlhGKDlMY54+2a9NTM88=";
   };
 
   postPatch = ''
@@ -34,7 +32,7 @@ buildPythonPackage rec {
 
   buildInputs = [ keyutils ];
   nativeBuildInputs = [ cython ];
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [ ];
 
   meta = {
     description = "Set of python bindings for keyutils";
