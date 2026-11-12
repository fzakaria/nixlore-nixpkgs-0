From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.numpyro: only use tensorflow-probability in tests if available
Date: Thu, 12 Nov 2026 15:09:24 +0000
Message-ID: <587229.patch.8c926ec49957@nixpkgs.nixlore.dev>
In-Reply-To: <587229@nixpkgs.nixlore.dev>
References: <587229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587229/commits/8c926ec499572b6f6f8787bbb8f71d70dc012ea5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numpyro/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/numpyro/default.nix b/pkgs/development/python-modules/numpyro/default.nix
index 3bb32b97d79e..c8a9b810bc1e 100644
--- a/pkgs/development/python-modules/numpyro/default.nix
+++ b/pkgs/development/python-modules/numpyro/default.nix
@@ -25,6 +25,7 @@
   pytest-xdist,
   pytestCheckHook,
   scikit-learn,
+  tensorflow,
   tensorflow-probability,
 }:
 
@@ -61,6 +62,9 @@ buildPythonPackage (finalAttrs: {
     pytest-xdist
     pytestCheckHook
     scikit-learn
+  ]
+  # tensorflow (required by tensorflow-probability) is not available for all python versions
+  ++ lib.optionals tensorflow.meta.available [
     tensorflow-probability
   ];
 
@@ -122,6 +126,10 @@ buildPythonPackage (finalAttrs: {
   disabledTestPaths = [
     # Require internet access
     "test/test_example_utils.py"
+  ]
+  ++ lib.optionals (!tensorflow.meta.available) [
+    # Requires tensorflow-probability
+    "test/contrib/test_tfp.py"
   ];
 
   meta = {
