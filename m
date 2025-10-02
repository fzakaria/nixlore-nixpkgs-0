From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.imageio: switch to fetchpatch
Date: Thu, 02 Oct 2025 18:41:44 +0000
Message-ID: <448052.patch.89a4017b0b90@nixpkgs.nixlore.dev>
In-Reply-To: <448052@nixpkgs.nixlore.dev>
References: <448052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448052/commits/89a4017b0b90203d742e57a608372085fdc0d2a8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/imageio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/imageio/default.nix b/pkgs/development/python-modules/imageio/default.nix
index aad60795f8cf..68dcc85cf483 100644
--- a/pkgs/development/python-modules/imageio/default.nix
+++ b/pkgs/development/python-modules/imageio/default.nix
@@ -4,7 +4,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   isPyPy,
-  fetchpatch2,
+  fetchpatch,
 
   # build-system
   setuptools,
@@ -55,7 +55,7 @@ buildPythonPackage rec {
   };
 
   patches = [
-    (fetchpatch2 {
+    (fetchpatch {
       # https://github.com/imageio/imageio/issues/1139
       # https://github.com/imageio/imageio/pull/1144
       name = "fix-pyav-13-1-compat";
@@ -63,7 +63,7 @@ buildPythonPackage rec {
       excludes = [
         "setup.py"
       ];
-      hash = "sha256-xBYdhK6XmJJuChqXOIdRVf8X6/GpWLG+21+cPVZ4bVg=";
+      hash = "sha256-ycsW1YXtiO3ZecIF1crYaX6vg/nRW4bF4So5uWCVzME=";
     })
   ];
 
