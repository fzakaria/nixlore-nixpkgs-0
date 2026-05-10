From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mahotas: skip refcount tests on python 3.14
Date: Sun, 10 May 2026 14:01:07 +0000
Message-ID: <518709.patch.3256d9da561c@nixpkgs.nixlore.dev>
In-Reply-To: <518709@nixpkgs.nixlore.dev>
References: <518709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518709/commits/3256d9da561c88dc191a54b7fdf673964f9d7876
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mahotas/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/mahotas/default.nix b/pkgs/development/python-modules/mahotas/default.nix
index 9d0aa801707e..033e06da1f7a 100644
--- a/pkgs/development/python-modules/mahotas/default.nix
+++ b/pkgs/development/python-modules/mahotas/default.nix
@@ -2,6 +2,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   pillow,
+  pythonAtLeast,
   scipy,
   numpy,
   pytestCheckHook,
@@ -45,6 +46,11 @@ buildPythonPackage rec {
     "test_ellipse_axes"
     "test_normalize"
     "test_haralick3d"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    # sys.getrefcount semantics changed in 3.14
+    "test_close_holes_simple"
+    "test_watershed"
   ];
 
   pythonImportsCheck = [ "mahotas" ];
