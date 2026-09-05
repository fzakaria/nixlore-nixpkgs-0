From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] piper-tts: enable tests
Date: Sat, 05 Sep 2026 23:55:28 +0000
Message-ID: <560360.patch.2c21ac1273a8@nixpkgs.nixlore.dev>
In-Reply-To: <560360@nixpkgs.nixlore.dev>
References: <560360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560360/commits/2c21ac1273a873f5e768bb2addf152947627c254
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/piper-tts/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/pi/piper-tts/package.nix b/pkgs/by-name/pi/piper-tts/package.nix
index 81bfb4173402..1703466f35d2 100644
--- a/pkgs/by-name/pi/piper-tts/package.nix
+++ b/pkgs/by-name/pi/piper-tts/package.nix
@@ -127,6 +127,15 @@ python3Packages.buildPythonApplication rec {
     cp -Rv src/piper/train/vits $train/
   '';
 
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+  ];
+
+  disabledTests = [
+    # RuntimeError: cannot cache function '__o_fold': no locator available for file '/nix/store/byi2l9xb88xan6vf88xcx9vbklyvxha5-python3.14-librosa-1.0.0/lib/python3.14/site-packages/librosa/core/notation.py'
+    "test_training_phonemize_matches_inference_with_vowel_clusters"
+  ];
+
   pythonImportsCheck = [
     "piper"
     "piper.tashkeel"
