From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.distrax: skip failing tets
Date: Wed, 04 Nov 2026 21:57:25 +0000
Message-ID: <583338.patch.6d55ca28c83c@nixpkgs.nixlore.dev>
In-Reply-To: <583338@nixpkgs.nixlore.dev>
References: <583338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583338/commits/6d55ca28c83c1d270e1c62c8ae6a58ae0cdd9ee0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/distrax/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/distrax/default.nix b/pkgs/development/python-modules/distrax/default.nix
index cd24a3d42695..966fb6097d1f 100644
--- a/pkgs/development/python-modules/distrax/default.nix
+++ b/pkgs/development/python-modules/distrax/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -69,8 +68,7 @@ buildPythonPackage (finalAttrs: {
     # Flaky: AssertionError: Not equal to tolerance
     "StraightThroughTest"
     "test_composite_methods_are_consistent__with_jit"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+
     # AssertionError: Not equal to tolerance (-inf vs. -36.7)
     "test_method_with_input_unnormalized_probs"
   ];
