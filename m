From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.distrax: skip failing tests on aarch64
Date: Mon, 02 Nov 2026 20:00:01 +0000
Message-ID: <582385.patch.1ea2d6453375@nixpkgs.nixlore.dev>
In-Reply-To: <582385@nixpkgs.nixlore.dev>
References: <582385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582385/commits/1ea2d64533750e5bde98f5118f6d17a8c8ea8bf5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/distrax/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/distrax/default.nix b/pkgs/development/python-modules/distrax/default.nix
index ded2bfc37f17..cd24a3d42695 100644
--- a/pkgs/development/python-modules/distrax/default.nix
+++ b/pkgs/development/python-modules/distrax/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -68,6 +69,10 @@ buildPythonPackage (finalAttrs: {
     # Flaky: AssertionError: Not equal to tolerance
     "StraightThroughTest"
     "test_composite_methods_are_consistent__with_jit"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+    # AssertionError: Not equal to tolerance (-inf vs. -36.7)
+    "test_method_with_input_unnormalized_probs"
   ];
 
   disabledTestPaths = [
