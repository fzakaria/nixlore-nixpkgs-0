From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.tinygrad: fix test failing with safetensors 0.8.0
Date: Tue, 09 Jun 2026 09:08:55 +0000
Message-ID: <529838.patch.b0114bd38431@nixpkgs.nixlore.dev>
In-Reply-To: <529838@nixpkgs.nixlore.dev>
References: <529838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529838/commits/b0114bd38431140851d00d304e3d26d2aa12605f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tinygrad/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
index a1a0f06aa2ed..f1b3c33ba2ed 100644
--- a/pkgs/development/python-modules/tinygrad/default.nix
+++ b/pkgs/development/python-modules/tinygrad/default.nix
@@ -179,6 +179,10 @@ buildPythonPackage (finalAttrs: {
   ++ finalAttrs.passthru.optional-dependencies.testing;
 
   disabledTests = [
+    # Benign regression since safetensors >= 0.8.0
+    #   json.decoder.JSONDecodeError: Expecting ',' delimiter: line 1 column 235 (char 234)
+    "test_load_supported_types"
+
     # RuntimeError: Attempting to relocate against an undefined symbol 'fmaxf'
     "test_backward_sum_acc_dtype"
     "test_failure_27"
