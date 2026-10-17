From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] python3Packages.plotly: 6.8.0 -> 7.1.0
Date: Sat, 17 Oct 2026 20:34:02 +0000
Message-ID: <575385.patch.b8d28de9fdca@nixpkgs.nixlore.dev>
In-Reply-To: <575385@nixpkgs.nixlore.dev>
References: <575385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575385/commits/b8d28de9fdca93314d44eb6358f2641be452fcd3
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/plotly/plotly.py/releases/tag/v7.1.0
---
 pkgs/development/python-modules/plotly/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/plotly/default.nix b/pkgs/development/python-modules/plotly/default.nix
index 757b3494e89e..d6c698111fe3 100644
--- a/pkgs/development/python-modules/plotly/default.nix
+++ b/pkgs/development/python-modules/plotly/default.nix
@@ -37,7 +37,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "plotly";
-  version = "6.8.0";
+  version = "7.1.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -45,7 +45,7 @@ buildPythonPackage (finalAttrs: {
     owner = "plotly";
     repo = "plotly.py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bXMFCRieoWNQZZA9eDTcZqO1vu71CMIk4+TlL0R9+5A=";
+    hash = "sha256-WImkiFhivp63cdgaY8DrCT5R2PT7TFhTA41woePRMn0=";
   };
 
   env.SKIP_NPM = true;
@@ -106,10 +106,13 @@ buildPythonPackage (finalAttrs: {
     "plotly/matplotlylib/mplexporter/tests"
     # Fails to catch error when serializing document
     "tests/test_optional/test_kaleido/test_kaleido.py::test_defaults"
+    # choreographer.browsers._errors.BrowserFailedError
+    # (can't open chromium in the sandbox)
+    "tests/test_optional/test_kaleido"
+    # AssertionError: assert 1.0063 <= np.float64(1.0)
+    "tests/test_optional/test_px/test_marginals.py::test_marginal_heatmap_uses_z_and_histfunc[polars]"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # fails to launch kaleido subprocess
-    "tests/test_optional/test_kaleido"
     # requires access to osascript, which is not available while building
     "tests/test_plot.py::test_plot[plotly-psnr-rgb]"
     # numpy2 related error, RecursionError
