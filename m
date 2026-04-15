From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.botorch: 0.17.0 -> 0.17.2
Date: Wed, 15 Apr 2026 20:58:40 +0000
Message-ID: <510416.patch.3c8100234107@nixpkgs.nixlore.dev>
In-Reply-To: <510416@nixpkgs.nixlore.dev>
References: <510416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510416/commits/3c8100234107b680e15f0620e0b2f070ae37b66f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/meta-pytorch/botorch/compare/v0.17.0...v0.17.2

Changelog: https://github.com/meta-pytorch/botorch/blob/v0.17.2/CHANGELOG.md
---
 .../python-modules/botorch/default.nix            | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/botorch/default.nix b/pkgs/development/python-modules/botorch/default.nix
index fb297754b330..827e86b7151a 100644
--- a/pkgs/development/python-modules/botorch/default.nix
+++ b/pkgs/development/python-modules/botorch/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "botorch";
-  version = "0.17.0";
+  version = "0.17.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "meta-pytorch";
     repo = "botorch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NDdXsmVdrTEXMXXVf89EkGXVOYnEcXwtzarB5niTNaw=";
+    hash = "sha256-KWkRdgOAhWoVRoBn0XvKhTQX3KPHJrzqWoiaKrYzi7o=";
   };
 
   build-system = [
@@ -82,10 +82,19 @@ buildPythonPackage (finalAttrs: {
     # RuntimeError: Boolean value of Tensor with more than one value is ambiguous
     "test_optimize_acqf_mixed_binary_only"
   ]
-  ++ lib.optionals (stdenv.buildPlatform.system == "x86_64-linux") [
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) [
     # stuck tests on hydra
     "test_moo_predictive_entropy_search"
   ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # RuntimeError: Failed to initialize cpuinfo!
+    "test_append_features"
+    "test_delattr_ctx"
+    "test_input_perturbation"
+    "test_module_rollback_ctx"
+    "test_parameter_rollback_ctx"
+    "test_zero_grad_ctx"
+  ]
   ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
     # RuntimeError: required keyword attribute 'value' has the wrong type
     "test_posterior_in_trace_mode"
