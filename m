From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.ai-edge-litert: relax libopenvino soversion
Date: Wed, 26 Aug 2026 12:41:11 +0000
Message-ID: <556726.patch.5f0c95f44f6f@nixpkgs.nixlore.dev>
In-Reply-To: <556726@nixpkgs.nixlore.dev>
References: <556726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556726/commits/5f0c95f44f6f639ce5782f0ecf028f4e0062d533
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/ai-edge-litert/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/ai-edge-litert/default.nix b/pkgs/development/python-modules/ai-edge-litert/default.nix
index 0aae44020c8a..3e87c5445ddd 100644
--- a/pkgs/development/python-modules/ai-edge-litert/default.nix
+++ b/pkgs/development/python-modules/ai-edge-litert/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchurl,
   lib,
+  patchelf,
   python,
   pythonAtLeast,
   stdenv,
@@ -70,6 +71,13 @@ buildPythonPackage {
     # TODO: npu-sdk
   };
 
+  preFixup = ''
+    while IFS= read -r -d "" so; do
+      ${patchelf}/bin/patchelf --replace-needed libopenvino.so.2630 libopenvino.so "$so"
+      ${patchelf}/bin/patchelf --replace-needed libopenvino_tensorflow_lite_frontend.so.2630 libopenvino_tensorflow_lite_frontend.so "$so"
+    done < <(find "$out" -type f \( -name '*.so' -o -name '*.so.*' \) -print0)
+  '';
+
   autoPatchelfIgnoreMissingDeps = [
     # Qualcomm Neural Network SDK
     # https://www.qualcomm.com/developer/software/qualcomm-ai-engine-direct-sdk
