From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.ai-edge-litert: 2.1.6 -> 2.3.0
Date: Thu, 19 Nov 2026 21:11:31 +0000
Message-ID: <590603.patch.02ee846b9b2d@nixpkgs.nixlore.dev>
In-Reply-To: <590603@nixpkgs.nixlore.dev>
References: <590603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590603/commits/02ee846b9b2d1a74514e8603106131c14ca47959
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/google-ai-edge/LiteRT/releases/tag/v2.2.0
https://github.com/google-ai-edge/LiteRT/releases/tag/v2.3.0
---
 .../python-modules/ai-edge-litert/default.nix | 12 ++--
 .../ai-edge-litert/release.json               | 62 +++++++++----------
 2 files changed, 37 insertions(+), 37 deletions(-)

diff --git a/pkgs/development/python-modules/ai-edge-litert/default.nix b/pkgs/development/python-modules/ai-edge-litert/default.nix
index 3e87c5445ddd..2dff982327f2 100644
--- a/pkgs/development/python-modules/ai-edge-litert/default.nix
+++ b/pkgs/development/python-modules/ai-edge-litert/default.nix
@@ -14,6 +14,7 @@
   # dependencies
   backports-strenum,
   flatbuffers,
+  ml-dtypes,
   numpy,
   protobuf,
   tqdm,
@@ -21,7 +22,6 @@
 
   # optional-dependencies
   lark,
-  ml-dtypes,
 }:
 
 let
@@ -53,8 +53,8 @@ buildPythonPackage {
   buildInputs = [ openvino-native ];
 
   dependencies = [
-    backports-strenum
     flatbuffers
+    ml-dtypes
     numpy
     protobuf
     tqdm
@@ -64,7 +64,6 @@ buildPythonPackage {
   optional-dependencies = {
     model-utils = [
       lark
-      ml-dtypes
       # TODO :xdsl
     ];
     # TODO: npu-intel
@@ -73,8 +72,8 @@ buildPythonPackage {
 
   preFixup = ''
     while IFS= read -r -d "" so; do
-      ${patchelf}/bin/patchelf --replace-needed libopenvino.so.2630 libopenvino.so "$so"
-      ${patchelf}/bin/patchelf --replace-needed libopenvino_tensorflow_lite_frontend.so.2630 libopenvino_tensorflow_lite_frontend.so "$so"
+      ${patchelf}/bin/patchelf --replace-needed libopenvino.so.2631 libopenvino.so "$so"
+      ${patchelf}/bin/patchelf --replace-needed libopenvino_tensorflow_lite_frontend.so.2631 libopenvino_tensorflow_lite_frontend.so "$so"
     done < <(find "$out" -type f \( -name '*.so' -o -name '*.so.*' \) -print0)
   '';
 
@@ -83,11 +82,12 @@ buildPythonPackage {
     # https://www.qualcomm.com/developer/software/qualcomm-ai-engine-direct-sdk
     "libQnnHtp.so"
     "libQnnIr.so"
+    "libQnnLpai.so"
     "libQnnSaver.so"
     "libQnnSystem.so"
   ];
 
-  pythonRemoveDeps = lib.optionals (pythonAtLeast "3.12") [
+  pythonRemoveDeps = [
     # https://github.com/google-ai-edge/LiteRT/pull/5298
     "backports.strenum"
   ];
diff --git a/pkgs/development/python-modules/ai-edge-litert/release.json b/pkgs/development/python-modules/ai-edge-litert/release.json
index f4f8a3e6dbb1..cc828588950f 100644
--- a/pkgs/development/python-modules/ai-edge-litert/release.json
+++ b/pkgs/development/python-modules/ai-edge-litert/release.json
@@ -1,70 +1,70 @@
 {
-  "version": "2.1.6",
+  "version": "2.3.0",
   "src": {
     "aarch64-darwin": {
       "3.10": {
-        "url": "https://files.pythonhosted.org/packages/5e/54/715ddb9b9314995c9aaf5240c9ffe8923a4ae45b2e1703c9be37ea1dc824/ai_edge_litert-2.1.6-cp310-cp310-macosx_12_0_arm64.whl",
-        "hash": "sha256-IFf4mWZm6OKlLtRf4W2MwjdDSgLteEXS/r7c6xgR9m0="
+        "url": "https://files.pythonhosted.org/packages/98/3c/cabb25a96e037f28fc4686eb10fc0b66d7a6ca6a1d94990194eed8480d02/ai_edge_litert-2.3.0-cp310-cp310-macosx_12_0_arm64.whl",
+        "hash": "sha256-JZQzoAMUntsJH3fL7HlI5tLdz55bmD6XRmyh6H+GiQk="
       },
       "3.11": {
-        "url": "https://files.pythonhosted.org/packages/b6/3d/41a85023e1c6cc76d895f3ba6ac7c22b0785db7e08d0827ebeb8a403eefc/ai_edge_litert-2.1.6-cp311-cp311-macosx_12_0_arm64.whl",
-        "hash": "sha256-7fWYgUAE5ZS0DIiPUsrlnpUNvv/YIeg7pF0o2woKo/U="
+        "url": "https://files.pythonhosted.org/packages/75/21/240532bbf1c3b297481c9ac3147ed5a321b5ad9ec5b0d006ee46ec56dee9/ai_edge_litert-2.3.0-cp311-cp311-macosx_12_0_arm64.whl",
+        "hash": "sha256-2hnLGtCNURNgDRA4++c5DnTjj8s+kq+G1WpgEgND5tI="
       },
       "3.12": {
-        "url": "https://files.pythonhosted.org/packages/52/d5/164aaf69f60f72b7076900ef1cc6153bf50d82cd15202bdf1239c0dbfb1c/ai_edge_litert-2.1.6-cp312-cp312-macosx_12_0_arm64.whl",
-        "hash": "sha256-Wt8Mmv3mFR3H8pidA5yADzBg2Y1Au138leQmrU6zaAs="
+        "url": "https://files.pythonhosted.org/packages/6f/12/86fe17e7069ae792c6e21c523151b34fc03b29a886340e760feaf40237dc/ai_edge_litert-2.3.0-cp312-cp312-macosx_12_0_arm64.whl",
+        "hash": "sha256-LNkvAvyWFnVWcAJ8WwIL/uXHKuUM9dM+kkZahjtwWos="
       },
       "3.13": {
-        "url": "https://files.pythonhosted.org/packages/ad/92/578b31c4c05afa9081a664cd86afe33c304fecd70de1c2a4d3a3b9ca51c9/ai_edge_litert-2.1.6-cp313-cp313-macosx_12_0_arm64.whl",
-        "hash": "sha256-Loo/kvpAdpAYlTO+qLZNSbsbip6W9we6J+GmSpw8yM8="
+        "url": "https://files.pythonhosted.org/packages/8b/75/193315cb2b09d5a477cd2166304dc1dd174b71a3ad5f7da63e3c003a66d2/ai_edge_litert-2.3.0-cp313-cp313-macosx_12_0_arm64.whl",
+        "hash": "sha256-tMT6Z0QsWt2aWitnLuiF4744qPUX0+wz77ScPsV9UmE="
       },
       "3.14": {
-        "url": "https://files.pythonhosted.org/packages/a7/0e/f13a9f88c5705dead5792ecd4e1956cdec9a3b0dda517e5007bcce909dea/ai_edge_litert-2.1.6-cp314-cp314-macosx_12_0_arm64.whl",
-        "hash": "sha256-+ljh3fOdjWwZDbgIv4KJ8imH+/QS7QEHoSYXEIxRvJQ="
+        "url": "https://files.pythonhosted.org/packages/d4/2c/c37dc051e0b1acdf4a35d597269fcb6ad417da5a2abc5188ecb8c7ffa58b/ai_edge_litert-2.3.0-cp314-cp314-macosx_12_0_arm64.whl",
+        "hash": "sha256-Yfzy5rJw0wDC5zIzAyUyTfA23Z7FR95tbwc+qkOPvI8="
       }
     },
     "aarch64-linux": {
       "3.10": {
-        "url": "https://files.pythonhosted.org/packages/42/a5/e6cc6cb394efc58c1aa4f0007491cdf0ef1fa9f509812c6630ee60dbeac0/ai_edge_litert-2.1.6-cp310-cp310-manylinux_2_27_aarch64.whl",
-        "hash": "sha256-9b4Zc03OJDwUEQbDaZOVti13CmH+3Ql7OhCvggBr9X8="
+        "url": "https://files.pythonhosted.org/packages/62/20/ed5f97923f35d96a186f3ce1a2f0817427bbab111b74b4b7af045fac9c10/ai_edge_litert-2.3.0-cp310-cp310-manylinux_2_27_aarch64.whl",
+        "hash": "sha256-py/DXWbB2LF/UrGVv7ObiaqDnTnqbg1X+4jXesWuuMk="
       },
       "3.11": {
-        "url": "https://files.pythonhosted.org/packages/53/b5/da7057bfd08f270b5d924c4daba62a583df6dc25d916955fc7543d1c8847/ai_edge_litert-2.1.6-cp311-cp311-manylinux_2_27_aarch64.whl",
-        "hash": "sha256-hHXRjHNpjZJEOArXL2fK9UDlxy2agMZtF8S4HKgaIcg="
+        "url": "https://files.pythonhosted.org/packages/33/68/446c2685f5752eef7891dc8a43ca27bd393461ea0caac7c413587c2f4535/ai_edge_litert-2.3.0-cp311-cp311-manylinux_2_27_aarch64.whl",
+        "hash": "sha256-hT/GCPltqHvV80WEZd+5q78Y1a5rlOzqzq1AcUbxda4="
       },
       "3.12": {
-        "url": "https://files.pythonhosted.org/packages/b7/24/4f490bc5df4e3c5e796de20437804da9982e565cb9eba0d862eb20efa2b7/ai_edge_litert-2.1.6-cp312-cp312-manylinux_2_27_aarch64.whl",
-        "hash": "sha256-6Kpjk+EpP6yDf3ZLWpuj74G7FgaMlKIGjZ37EJok47k="
+        "url": "https://files.pythonhosted.org/packages/77/89/2bdb0260c4182358c0948316109a3850c37aa15b87665f4b12fb51ea706c/ai_edge_litert-2.3.0-cp312-cp312-manylinux_2_27_aarch64.whl",
+        "hash": "sha256-mJFhGyOofMKs5g5LXumi7m8Pt/OV8AlHCWGubmMQ4bg="
       },
       "3.13": {
-        "url": "https://files.pythonhosted.org/packages/4f/f6/277760deec426c52d4138eb406750d23e83eff22562201214ba867eac5c0/ai_edge_litert-2.1.6-cp313-cp313-manylinux_2_27_aarch64.whl",
-        "hash": "sha256-WBncr+YgBUg3RGNt/kKfzUKaKbo4IYfusVbdoq2i+Cw="
+        "url": "https://files.pythonhosted.org/packages/b2/ad/234674ab4781ff1822c26794488b5640512bc61011a6b3490bfecdc46aa1/ai_edge_litert-2.3.0-cp313-cp313-manylinux_2_27_aarch64.whl",
+        "hash": "sha256-KrceT136ZbOIJjS0J1X0VfPnQVYw1yAgC9eScz4V4lc="
       },
       "3.14": {
-        "url": "https://files.pythonhosted.org/packages/a8/e1/7c1f0b91bbc6dd36447b786689f846b63369adfb45582b69c30303dd0d85/ai_edge_litert-2.1.6-cp314-cp314-manylinux_2_27_aarch64.whl",
-        "hash": "sha256-/DYRFMaMGUzp7p5rJ0j6QNI66p4SFzIl7wr/6CM1MJk="
+        "url": "https://files.pythonhosted.org/packages/3b/16/49b1997efd47ac188c8eb23473c328ad9e2ddb4dd1f14bb44628074aa169/ai_edge_litert-2.3.0-cp314-cp314-manylinux_2_27_aarch64.whl",
+        "hash": "sha256-iZtBQjsw887xzoo2FEMJL97vxNU2EyURY0+iFUg0ewo="
       }
     },
     "x86_64-linux": {
       "3.10": {
-        "url": "https://files.pythonhosted.org/packages/d4/c1/7ad1f383e0b641c34d2235cc5a70b2aa9d5ea015ab0b389e94fd6729ef7c/ai_edge_litert-2.1.6-cp310-cp310-manylinux_2_27_x86_64.whl",
-        "hash": "sha256-4DfkGhXDKFMC2o6/Mv8oWwhcVhbpKe2TzS9WNTHX2Zg="
+        "url": "https://files.pythonhosted.org/packages/50/8f/185ceea9c2634f5ba64244b33bbb210df6813ab2ed07558f63b4ad22f445/ai_edge_litert-2.3.0-cp310-cp310-manylinux_2_27_x86_64.whl",
+        "hash": "sha256-4QRoPuDerRJDACohhjfMQ1w2/bARA3mTNQJyUjFOcns="
       },
       "3.11": {
-        "url": "https://files.pythonhosted.org/packages/b2/b9/c7153b2f6f37bc521876b8fa86125eb618bba9d84b20ba0bc5c05795eda7/ai_edge_litert-2.1.6-cp311-cp311-manylinux_2_27_x86_64.whl",
-        "hash": "sha256-r08rpoH6LGiHRsvX3dcaK7vdnmpRqmCdOCv6130caV4="
+        "url": "https://files.pythonhosted.org/packages/65/da/254ec1df4f28ae0d03c410921053b570b116bd917dd64c296bdcc4b5192b/ai_edge_litert-2.3.0-cp311-cp311-manylinux_2_27_x86_64.whl",
+        "hash": "sha256-HxUHimcl0jV9nekiFmTCmvoFRdgHVZxfcZnOXkC5ayM="
       },
       "3.12": {
-        "url": "https://files.pythonhosted.org/packages/39/df/08defcb80cfe1782a51b58184300ca592f302d7cd1e3d26d5adcd11bb588/ai_edge_litert-2.1.6-cp312-cp312-manylinux_2_27_x86_64.whl",
-        "hash": "sha256-AVbZBRyaJQDNTE7O23dnbv8LRb2O+xAB6OcwqM0NtO4="
+        "url": "https://files.pythonhosted.org/packages/94/db/defacfb96eb7ddf6145dc6bc0b0c64bc221364e413662ef8216bae8258e8/ai_edge_litert-2.3.0-cp312-cp312-manylinux_2_27_x86_64.whl",
+        "hash": "sha256-3J9Wwj4NzxgrbDXyP7sQLtBIKWWIiCuAbV7/dlTATIg="
       },
       "3.13": {
-        "url": "https://files.pythonhosted.org/packages/b3/8e/9264ce26ca8735f716b5f1ac6e76e37370e271da1010bf1a9a46c2a9771b/ai_edge_litert-2.1.6-cp313-cp313-manylinux_2_27_x86_64.whl",
-        "hash": "sha256-x8k/sNwqHUV1BENzHQGTl0c3+fH/s262wYib37Yb8JE="
+        "url": "https://files.pythonhosted.org/packages/81/5f/24ee5e5f52c2fbf02801b557c4a29043b0070eb75cb32569ffe1d4bbb48a/ai_edge_litert-2.3.0-cp313-cp313-manylinux_2_27_x86_64.whl",
+        "hash": "sha256-mFrDgj/h1dagTPX2E8wq35ipyKRWrwte+o2axrEY6hQ="
       },
       "3.14": {
-        "url": "https://files.pythonhosted.org/packages/1a/f8/b52c02e4893511c31c8f2d7e6be14d50da872fc8c335b5d7dd9b18a38ef4/ai_edge_litert-2.1.6-cp314-cp314-manylinux_2_27_x86_64.whl",
-        "hash": "sha256-MDyzLKM+jRKpNg3YoTDCp8lLfnVyfaNL4urKtl8NqMY="
+        "url": "https://files.pythonhosted.org/packages/38/58/087131ec133c1b69eaf393fdcedc11a128296c94d7d31f7638edfe9ef76d/ai_edge_litert-2.3.0-cp314-cp314-manylinux_2_27_x86_64.whl",
+        "hash": "sha256-aV9RZLZuvbCju7TtxNcCTofGWg5BfUjQotslA7wBt40="
       }
     }
   }
