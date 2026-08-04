From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.ai-edge-litert: 2.1.5 -> 2.1.6
Date: Tue, 04 Aug 2026 16:17:48 +0000
Message-ID: <549199.patch.61f000a49a73@nixpkgs.nixlore.dev>
In-Reply-To: <549199@nixpkgs.nixlore.dev>
References: <549199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549199/commits/61f000a49a73fcc44cbbc31c43c707357096fe9b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/google-ai-edge/LiteRT/releases/tag/v2.1.6
---
 .../python-modules/ai-edge-litert/default.nix | 20 +++---
 .../ai-edge-litert/release.json               | 62 +++++++++----------
 2 files changed, 41 insertions(+), 41 deletions(-)

diff --git a/pkgs/development/python-modules/ai-edge-litert/default.nix b/pkgs/development/python-modules/ai-edge-litert/default.nix
index 5d4365ef1fd0..0aae44020c8a 100644
--- a/pkgs/development/python-modules/ai-edge-litert/default.nix
+++ b/pkgs/development/python-modules/ai-edge-litert/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchurl,
   lib,
-  patchelf,
   python,
   pythonAtLeast,
   stdenv,
@@ -50,9 +49,7 @@ buildPythonPackage {
 
   nativeBuildInputs = [ autoPatchelfHook ];
 
-  buildInputs = [
-    openvino-native
-  ];
+  buildInputs = [ openvino-native ];
 
   dependencies = [
     backports-strenum
@@ -69,15 +66,18 @@ buildPythonPackage {
       ml-dtypes
       # TODO :xdsl
     ];
+    # TODO: npu-intel
     # TODO: npu-sdk
   };
 
-  preFixup = ''
-    while IFS= read -r -d "" so; do
-      ${patchelf}/bin/patchelf --replace-needed libopenvino.so.2620 libopenvino.so "$so"
-      ${patchelf}/bin/patchelf --replace-needed libopenvino_tensorflow_lite_frontend.so.2620 libopenvino_tensorflow_lite_frontend.so "$so"
-    done < <(find "$out" -type f \( -name '*.so' -o -name '*.so.*' \) -print0)
-  '';
+  autoPatchelfIgnoreMissingDeps = [
+    # Qualcomm Neural Network SDK
+    # https://www.qualcomm.com/developer/software/qualcomm-ai-engine-direct-sdk
+    "libQnnHtp.so"
+    "libQnnIr.so"
+    "libQnnSaver.so"
+    "libQnnSystem.so"
+  ];
 
   pythonRemoveDeps = lib.optionals (pythonAtLeast "3.12") [
     # https://github.com/google-ai-edge/LiteRT/pull/5298
diff --git a/pkgs/development/python-modules/ai-edge-litert/release.json b/pkgs/development/python-modules/ai-edge-litert/release.json
index ab67f1a8ec95..f4f8a3e6dbb1 100644
--- a/pkgs/development/python-modules/ai-edge-litert/release.json
+++ b/pkgs/development/python-modules/ai-edge-litert/release.json
@@ -1,70 +1,70 @@
 {
-  "version": "2.1.5",
+  "version": "2.1.6",
   "src": {
     "aarch64-darwin": {
       "3.10": {
-        "url": "https://files.pythonhosted.org/packages/e8/f3/348482b341c92733d10fab18b9dfff80a51009f955b5e5e28639fa77b7c9/ai_edge_litert-2.1.5-cp310-cp310-macosx_12_0_arm64.whl",
-        "hash": "sha256-wdVY2AHseD+ilzD4fHPGbuYJ5mtVa4NnX4HFvnK/QWc="
+        "url": "https://files.pythonhosted.org/packages/5e/54/715ddb9b9314995c9aaf5240c9ffe8923a4ae45b2e1703c9be37ea1dc824/ai_edge_litert-2.1.6-cp310-cp310-macosx_12_0_arm64.whl",
+        "hash": "sha256-IFf4mWZm6OKlLtRf4W2MwjdDSgLteEXS/r7c6xgR9m0="
       },
       "3.11": {
-        "url": "https://files.pythonhosted.org/packages/e4/7f/ec543ef2f79cf5b5909521cb614162ec1e6fc9df863ccae23142260dd8c7/ai_edge_litert-2.1.5-cp311-cp311-macosx_12_0_arm64.whl",
-        "hash": "sha256-z5pumGd9Jv2QDslFmhnPXM6flMZBMtcoSF7rmszVwWI="
+        "url": "https://files.pythonhosted.org/packages/b6/3d/41a85023e1c6cc76d895f3ba6ac7c22b0785db7e08d0827ebeb8a403eefc/ai_edge_litert-2.1.6-cp311-cp311-macosx_12_0_arm64.whl",
+        "hash": "sha256-7fWYgUAE5ZS0DIiPUsrlnpUNvv/YIeg7pF0o2woKo/U="
       },
       "3.12": {
-        "url": "https://files.pythonhosted.org/packages/d1/37/cf525a4ed6aff573b10a162b7bff19673e50ce6f45daac0a095dcd099a28/ai_edge_litert-2.1.5-cp312-cp312-macosx_12_0_arm64.whl",
-        "hash": "sha256-ti/T2Q5kO8w+OjGIWnY2tWYlJ9SMJxVM8HeT8miW8Bg="
+        "url": "https://files.pythonhosted.org/packages/52/d5/164aaf69f60f72b7076900ef1cc6153bf50d82cd15202bdf1239c0dbfb1c/ai_edge_litert-2.1.6-cp312-cp312-macosx_12_0_arm64.whl",
+        "hash": "sha256-Wt8Mmv3mFR3H8pidA5yADzBg2Y1Au138leQmrU6zaAs="
       },
       "3.13": {
-        "url": "https://files.pythonhosted.org/packages/3d/fd/28f24305904954f31ee1a979eea39b670c6a1ab13cf6e5e4fe5f128e9eff/ai_edge_litert-2.1.5-cp313-cp313-macosx_12_0_arm64.whl",
-        "hash": "sha256-KvFmhaTMiSPZqJ7lxzK4xmrixNDLU42867o7k6+2Yso="
+        "url": "https://files.pythonhosted.org/packages/ad/92/578b31c4c05afa9081a664cd86afe33c304fecd70de1c2a4d3a3b9ca51c9/ai_edge_litert-2.1.6-cp313-cp313-macosx_12_0_arm64.whl",
+        "hash": "sha256-Loo/kvpAdpAYlTO+qLZNSbsbip6W9we6J+GmSpw8yM8="
       },
       "3.14": {
-        "url": "https://files.pythonhosted.org/packages/5e/51/34f0ad0def8b15093d602ca6904b129d3ab242ae4711c872190d5c95c010/ai_edge_litert-2.1.5-cp314-cp314-macosx_12_0_arm64.whl",
-        "hash": "sha256-WX6nn5R0Usecp+nder/trWF5MChR30pLtMdVBpovX/4="
+        "url": "https://files.pythonhosted.org/packages/a7/0e/f13a9f88c5705dead5792ecd4e1956cdec9a3b0dda517e5007bcce909dea/ai_edge_litert-2.1.6-cp314-cp314-macosx_12_0_arm64.whl",
+        "hash": "sha256-+ljh3fOdjWwZDbgIv4KJ8imH+/QS7QEHoSYXEIxRvJQ="
       }
     },
     "aarch64-linux": {
       "3.10": {
-        "url": "https://files.pythonhosted.org/packages/b8/a5/f4d3bf26fe7d596d14230114c0da1f0b8f9ccfe4baeeeb4c1f5caaeabd4f/ai_edge_litert-2.1.5-cp310-cp310-manylinux_2_27_aarch64.whl",
-        "hash": "sha256-BrnC6ipsnFSg8fFIJeJlEcdd38FA2oHyZBUdlL6gyEU="
+        "url": "https://files.pythonhosted.org/packages/42/a5/e6cc6cb394efc58c1aa4f0007491cdf0ef1fa9f509812c6630ee60dbeac0/ai_edge_litert-2.1.6-cp310-cp310-manylinux_2_27_aarch64.whl",
+        "hash": "sha256-9b4Zc03OJDwUEQbDaZOVti13CmH+3Ql7OhCvggBr9X8="
       },
       "3.11": {
-        "url": "https://files.pythonhosted.org/packages/3b/84/a1ec0a9c6c345e79207b2a3a2a8e1e9572f412143100dc650f332c53d84f/ai_edge_litert-2.1.5-cp311-cp311-manylinux_2_27_aarch64.whl",
-        "hash": "sha256-Ht+D0TKRmwuVu13tZOeb/tAYFo01hMKPowqOsNO/yms="
+        "url": "https://files.pythonhosted.org/packages/53/b5/da7057bfd08f270b5d924c4daba62a583df6dc25d916955fc7543d1c8847/ai_edge_litert-2.1.6-cp311-cp311-manylinux_2_27_aarch64.whl",
+        "hash": "sha256-hHXRjHNpjZJEOArXL2fK9UDlxy2agMZtF8S4HKgaIcg="
       },
       "3.12": {
-        "url": "https://files.pythonhosted.org/packages/4a/6f/b43fc56831ecc439a6e6eb0e1bfdffbfe6213e8c706aa421017dce1ac56b/ai_edge_litert-2.1.5-cp312-cp312-manylinux_2_27_aarch64.whl",
-        "hash": "sha256-HSgnIs37cLtC1Ff0v+d4n4gYfMrdc/6p8BB9zm6Y/kU="
+        "url": "https://files.pythonhosted.org/packages/b7/24/4f490bc5df4e3c5e796de20437804da9982e565cb9eba0d862eb20efa2b7/ai_edge_litert-2.1.6-cp312-cp312-manylinux_2_27_aarch64.whl",
+        "hash": "sha256-6Kpjk+EpP6yDf3ZLWpuj74G7FgaMlKIGjZ37EJok47k="
       },
       "3.13": {
-        "url": "https://files.pythonhosted.org/packages/d3/88/e7e32b37f972b4877df788d1ad0995388f823d74dc2743b200bf71a25a53/ai_edge_litert-2.1.5-cp313-cp313-manylinux_2_27_aarch64.whl",
-        "hash": "sha256-V1BunpuR7gTkzz6YbRhLDJLxqp9RDDKEGDXA1xmn+7U="
+        "url": "https://files.pythonhosted.org/packages/4f/f6/277760deec426c52d4138eb406750d23e83eff22562201214ba867eac5c0/ai_edge_litert-2.1.6-cp313-cp313-manylinux_2_27_aarch64.whl",
+        "hash": "sha256-WBncr+YgBUg3RGNt/kKfzUKaKbo4IYfusVbdoq2i+Cw="
       },
       "3.14": {
-        "url": "https://files.pythonhosted.org/packages/42/43/2b8ef317dca3096372cbf820aa5a3a6c8857dad67f31840a1e17a951e2d3/ai_edge_litert-2.1.5-cp314-cp314-manylinux_2_27_aarch64.whl",
-        "hash": "sha256-QdLoJn8EftFPFKX/Tg9nepxRQ90Xo2mRUT+Mxe9YCjs="
+        "url": "https://files.pythonhosted.org/packages/a8/e1/7c1f0b91bbc6dd36447b786689f846b63369adfb45582b69c30303dd0d85/ai_edge_litert-2.1.6-cp314-cp314-manylinux_2_27_aarch64.whl",
+        "hash": "sha256-/DYRFMaMGUzp7p5rJ0j6QNI66p4SFzIl7wr/6CM1MJk="
       }
     },
     "x86_64-linux": {
       "3.10": {
-        "url": "https://files.pythonhosted.org/packages/a6/ce/e48f602f2c9ad380faf99d15f4a1d7c563a43980725bb5d6f0badff8f4a1/ai_edge_litert-2.1.5-cp310-cp310-manylinux_2_27_x86_64.whl",
-        "hash": "sha256-kK9Ncm40RY9Q8BEY/nv4prIjqCDmmByddB8I2PhIlwY="
+        "url": "https://files.pythonhosted.org/packages/d4/c1/7ad1f383e0b641c34d2235cc5a70b2aa9d5ea015ab0b389e94fd6729ef7c/ai_edge_litert-2.1.6-cp310-cp310-manylinux_2_27_x86_64.whl",
+        "hash": "sha256-4DfkGhXDKFMC2o6/Mv8oWwhcVhbpKe2TzS9WNTHX2Zg="
       },
       "3.11": {
-        "url": "https://files.pythonhosted.org/packages/9a/44/3c365bc63b744316ef61c75761e53f34f9cdc0ba31fddc1d1039ca5322b4/ai_edge_litert-2.1.5-cp311-cp311-manylinux_2_27_x86_64.whl",
-        "hash": "sha256-fFTkVYmDH7ruwUgd9TDjNtARIAKmGTvCj3qvpfSJijo="
+        "url": "https://files.pythonhosted.org/packages/b2/b9/c7153b2f6f37bc521876b8fa86125eb618bba9d84b20ba0bc5c05795eda7/ai_edge_litert-2.1.6-cp311-cp311-manylinux_2_27_x86_64.whl",
+        "hash": "sha256-r08rpoH6LGiHRsvX3dcaK7vdnmpRqmCdOCv6130caV4="
       },
       "3.12": {
-        "url": "https://files.pythonhosted.org/packages/c9/20/a76ba29b1c4c3009b5c64f4ec7f5fe5165104fe15481bd79b55927948541/ai_edge_litert-2.1.5-cp312-cp312-manylinux_2_27_x86_64.whl",
-        "hash": "sha256-8cbY20OCiQiBuuuO0TwIAq2gIuCxBLDbj8zzE1OJnuA="
+        "url": "https://files.pythonhosted.org/packages/39/df/08defcb80cfe1782a51b58184300ca592f302d7cd1e3d26d5adcd11bb588/ai_edge_litert-2.1.6-cp312-cp312-manylinux_2_27_x86_64.whl",
+        "hash": "sha256-AVbZBRyaJQDNTE7O23dnbv8LRb2O+xAB6OcwqM0NtO4="
       },
       "3.13": {
-        "url": "https://files.pythonhosted.org/packages/7d/c1/5192c360a467dd6e09fa28388022c37bca5d9777e616da40dc5d517186a9/ai_edge_litert-2.1.5-cp313-cp313-manylinux_2_27_x86_64.whl",
-        "hash": "sha256-t4JeE0VKkOekeC7NtvbZh6K8yRR6qQ6xgRk4Z79pbyQ="
+        "url": "https://files.pythonhosted.org/packages/b3/8e/9264ce26ca8735f716b5f1ac6e76e37370e271da1010bf1a9a46c2a9771b/ai_edge_litert-2.1.6-cp313-cp313-manylinux_2_27_x86_64.whl",
+        "hash": "sha256-x8k/sNwqHUV1BENzHQGTl0c3+fH/s262wYib37Yb8JE="
       },
       "3.14": {
-        "url": "https://files.pythonhosted.org/packages/c2/d5/9640952de755409c84e09eec5d107675c59fe4f4859391464275eb2c3db6/ai_edge_litert-2.1.5-cp314-cp314-manylinux_2_27_x86_64.whl",
-        "hash": "sha256-T6ENmbL4ZHZ4hQaE0xB1+7ME9QU11XiMLKk+JzznJ6g="
+        "url": "https://files.pythonhosted.org/packages/1a/f8/b52c02e4893511c31c8f2d7e6be14d50da872fc8c335b5d7dd9b18a38ef4/ai_edge_litert-2.1.6-cp314-cp314-manylinux_2_27_x86_64.whl",
+        "hash": "sha256-MDyzLKM+jRKpNg3YoTDCp8lLfnVyfaNL4urKtl8NqMY="
       }
     }
   }
