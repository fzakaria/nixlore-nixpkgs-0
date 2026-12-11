From: "bileamScheuvens" <benedictbileam@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.optuna: 4.9.0 -> 5.1.0
Date: Fri, 11 Dec 2026 11:26:43 +0000
Message-ID: <600739.patch.d96d49d5126b@nixpkgs.nixlore.dev>
In-Reply-To: <600739@nixpkgs.nixlore.dev>
References: <600739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600739/commits/d96d49d5126b50c5c7373fa9f9c185054624a79e
X-GitHub-Login: bileamScheuvens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/optuna/default.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/optuna/default.nix b/pkgs/development/python-modules/optuna/default.nix
index 056117f17f66..7a96cfb3f27f 100644
--- a/pkgs/development/python-modules/optuna/default.nix
+++ b/pkgs/development/python-modules/optuna/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
 
   # build-system
   setuptools,
@@ -44,24 +43,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "optuna";
-  version = "4.9.0";
+  version = "5.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "optuna";
     repo = "optuna";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BoRy5LSzMl9w5KS9BW1uHUTcEj1ZyYp4nWykPgq6ckI=";
+    hash = "sha256-8ERLgSj9oQvkW+dRkpmQbh9arBZYyK5zF7Bbv00f8nE=";
   };
 
-  patches = [
-    # Fix test for pytest logger behavior changes
-    (fetchpatch {
-      url = "https://github.com/optuna/optuna/commit/ba57cff4a1990f3943cf250edc32d34e6ddd436d.patch";
-      hash = "sha256-SGsZcl+F62JN7LEAfmyanswl/tUZfZv4doh3lS5JSkQ=";
-    })
-  ];
-
   build-system = [
     setuptools
   ];
