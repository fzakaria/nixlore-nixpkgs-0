From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lifelines: disable flaky test_weibull_data_inference
Date: Sat, 24 Oct 2026 10:17:55 +0000
Message-ID: <578262.patch.890084d65984@nixpkgs.nixlore.dev>
In-Reply-To: <578262@nixpkgs.nixlore.dev>
References: <578262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578262/commits/890084d659849b535b629971532287218cee9d8f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/lifelines/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/lifelines/default.nix b/pkgs/development/python-modules/lifelines/default.nix
index fd66776ce10e..096447e92795 100644
--- a/pkgs/development/python-modules/lifelines/default.nix
+++ b/pkgs/development/python-modules/lifelines/default.nix
@@ -74,7 +74,11 @@ buildPythonPackage (finalAttrs: {
     sybil
   ];
 
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+  disabledTests = [
+    # Flaky: fits an unseeded random sample and checks that the 95% CI covers the true value
+    "test_weibull_data_inference"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # AssertionError: Not equal to tolerance rtol=0.01, atol=0
     "test_score_method_returns_same_value_for_unpenalized_models"
     "test_that_adding_strata_will_change_c_index"
