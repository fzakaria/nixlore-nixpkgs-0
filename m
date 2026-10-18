From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python3Packages.bsuite: remove invalid patches
Date: Sun, 18 Oct 2026 12:53:59 +0000
Message-ID: <575599.patch.a20d4946a80c@nixpkgs.nixlore.dev>
In-Reply-To: <575599@nixpkgs.nixlore.dev>
References: <575599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575599/commits/a20d4946a80c2c580993d13087cc2bb1296ef8ef
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/bsuite/default.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/development/python-modules/bsuite/default.nix b/pkgs/development/python-modules/bsuite/default.nix
index 783ddc125d1c..c35a5a7b4203 100644
--- a/pkgs/development/python-modules/bsuite/default.nix
+++ b/pkgs/development/python-modules/bsuite/default.nix
@@ -26,7 +26,6 @@
   dm-haiku,
   dm-sonnet,
   fetchPypi,
-  fetchpatch,
   optax,
   pytestCheckHook,
   rlax,
@@ -43,20 +42,6 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-GPHmxJ/0CSKItlfk+YPHeUaTMA+4U81l1Z4Cfe+hikA=";
   };
 
-  patches = [
-    # Convert np.int -> np.int32 since np.int is deprecated, https://github.com/google-deepmind/bsuite/pull/48
-    (fetchpatch {
-      url = "https://github.com/google-deepmind/bsuite/pull/48/commits/f8d81b2f1c27ef2c8c71ae286001ed879ea306ab.patch";
-      hash = "sha256-FXtvVS+U8brulq8Z27+yWIimB+kigGiUOIv1SHb1TA8=";
-    })
-    # Replace imp with importlib, https://github.com/google-deepmind/bsuite/pull/50
-    (fetchpatch {
-      name = "replace-imp.patch";
-      url = "https://github.com/google-deepmind/bsuite/commit/d08b63655c7efa5b5bb0f35e825e17549d23e812.patch";
-      hash = "sha256-V5p/6edNXTpEckuSuxJ/mvfJng5yE/pfeMoYbvlNpEo=";
-    })
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [
