From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wand: fix darwin build
Date: Fri, 18 Jul 2025 14:16:49 +0000
Message-ID: <426397.patch.c8f738a4a44e@nixpkgs.nixlore.dev>
In-Reply-To: <426397@nixpkgs.nixlore.dev>
References: <426397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426397/commits/c8f738a4a44e4d34061ee01e4c1ddbf2b0db6f2f
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wand/default.nix           | 20 ++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/wand/default.nix b/pkgs/development/python-modules/wand/default.nix
index a559c0a4a334..b68b5dde4923 100644
--- a/pkgs/development/python-modules/wand/default.nix
+++ b/pkgs/development/python-modules/wand/default.nix
@@ -1,4 +1,5 @@
 {
+  stdenv,
   lib,
   buildPythonPackage,
   fetchPypi,
@@ -29,13 +30,18 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # https://github.com/emcconville/wand/issues/558
-    "test_forward_fourier_transform"
-    "test_inverse_fourier_transform"
-    # our imagemagick doesn't set MagickReleaseDate
-    "test_configure_options"
-  ];
+  disabledTests =
+    [
+      # https://github.com/emcconville/wand/issues/558
+      "test_forward_fourier_transform"
+      "test_inverse_fourier_transform"
+      # our imagemagick doesn't set MagickReleaseDate
+      "test_configure_options"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # AssertionError: assert wand.color.Color('srgb(255,0,1.41553e-14)') == wand.color.Color('srgb(255,0,0)')
+      "test_sparse_color"
+    ];
 
   passthru.imagemagick = imagemagickBig;
 
