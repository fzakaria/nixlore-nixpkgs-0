From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-idzip: fix build
Date: Mon, 23 Mar 2026 07:12:20 +0000
Message-ID: <502447.patch.a207d7c58701@nixpkgs.nixlore.dev>
In-Reply-To: <502447@nixpkgs.nixlore.dev>
References: <502447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502447/commits/a207d7c58701449f2dc75157f56342e59915e6e8
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-idzip/default.nix         | 13 +------------
 1 file changed, 1 insertion(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/python-idzip/default.nix b/pkgs/development/python-modules/python-idzip/default.nix
index dea5a63508ae..20d05b95d516 100644
--- a/pkgs/development/python-modules/python-idzip/default.nix
+++ b/pkgs/development/python-modules/python-idzip/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
 
   setuptools,
 
@@ -21,17 +20,7 @@ buildPythonPackage rec {
     hash = "sha256-LAai0yRenGhBRdgTKA/T0bBrL0Aq+idFHt0NDMSLHMk=";
   };
 
-  patches = [
-    # fix collision
-    # https://github.com/bauman/python-idzip/pull/23
-    (fetchpatch {
-      name = "fix-bin-folder-collisions.patch";
-      url = "https://patch-diff.githubusercontent.com/raw/bauman/python-idzip/pull/23.patch";
-      hash = "sha256-4fPhLdY9MaH1aX6tqMT+NNNNDsyv87G0xBh4MC+5yQE=";
-    })
-  ];
-
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
