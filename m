From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.chex: skip failing tests
Date: Sun, 21 Dec 2025 10:06:13 +0000
Message-ID: <472927.patch.c4a987ff8230@nixpkgs.nixlore.dev>
In-Reply-To: <472927@nixpkgs.nixlore.dev>
References: <472927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472927/commits/c4a987ff8230cfda6add51bc25eda7058920e0e4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/google-deepmind/chex/issues/422
---
 pkgs/development/python-modules/chex/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/chex/default.nix b/pkgs/development/python-modules/chex/default.nix
index b023b751a4cd..dde855d7415c 100644
--- a/pkgs/development/python-modules/chex/default.nix
+++ b/pkgs/development/python-modules/chex/default.nix
@@ -56,6 +56,16 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTests = [
+    # Jax 0.8.2 incompatibility (reported at https://github.com/google-deepmind/chex/issues/422)
+    # AssertionError: AssertionError not raised
+    "test_assert_tree_is_on_device"
+    # AssertionError: "\[Chex\]\ [\s\S]*sharded arrays are disallowed" does not match ...
+    "test_assert_tree_is_on_host"
+    # AssertionError: [Chex] Assertion assert_tree_is_sharded failed: ...
+    "test_assert_tree_is_sharded"
+  ];
+
   meta = {
     description = "Library of utilities for helping to write reliable JAX code";
     homepage = "https://github.com/deepmind/chex";
