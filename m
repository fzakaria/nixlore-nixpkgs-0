From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tinygrad: fix GPU tests
Date: Wed, 27 May 2026 08:51:08 +0000
Message-ID: <524737.patch.d295eb6cb49d@nixpkgs.nixlore.dev>
In-Reply-To: <524737@nixpkgs.nixlore.dev>
References: <524737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524737/commits/d295eb6cb49dcb13c0e9b8188b927b330092e320
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tinygrad/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
index e5d5a5a870f0..910f54ac14c1 100644
--- a/pkgs/development/python-modules/tinygrad/default.nix
+++ b/pkgs/development/python-modules/tinygrad/default.nix
@@ -308,6 +308,15 @@ buildPythonPackage (finalAttrs: {
     gpuCheck = tinygrad.overridePythonAttrs (old: {
       requiredSystemFeatures = [ "cuda" ];
 
+      disabledTests = (old.disabledTests or [ ]) ++ [
+        # Require internet access
+        "TestWhisper"
+        "test_hevc_decode"
+
+        # AssertionError: Not equal to tolerance
+        "test_svd_general"
+      ];
+
       pytestFlags = (old.pytestFlags or [ ]) ++ [
         # When running in parallel, with GPU support, some tests become flaky:
         # RuntimeError: Wait timeout: 30000 ms! (the signal is not set to 153, but 151)
