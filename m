From: "Simonas Kazlauskas" <git@kazlauskas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ai-edge-litert: unbreak
Date: Sun, 05 Jul 2026 12:37:36 +0000
Message-ID: <538661.patch.7198eeede333@nixpkgs.nixlore.dev>
In-Reply-To: <538661@nixpkgs.nixlore.dev>
References: <538661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538661/commits/7198eeede333f1297056e66024db4ccd8ae5e4de
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The library we have in nixpkgs seems compatible enough, and there's no
way I'm being sniped into dealing with bazel, so this hack will have to
do.
---
 .../python-modules/ai-edge-litert/default.nix         | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ai-edge-litert/default.nix b/pkgs/development/python-modules/ai-edge-litert/default.nix
index 9c63fedc29b2..5d4365ef1fd0 100644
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
@@ -71,6 +72,13 @@ buildPythonPackage {
     # TODO: npu-sdk
   };
 
+  preFixup = ''
+    while IFS= read -r -d "" so; do
+      ${patchelf}/bin/patchelf --replace-needed libopenvino.so.2620 libopenvino.so "$so"
+      ${patchelf}/bin/patchelf --replace-needed libopenvino_tensorflow_lite_frontend.so.2620 libopenvino_tensorflow_lite_frontend.so "$so"
+    done < <(find "$out" -type f \( -name '*.so' -o -name '*.so.*' \) -print0)
+  '';
+
   pythonRemoveDeps = lib.optionals (pythonAtLeast "3.12") [
     # https://github.com/google-ai-edge/LiteRT/pull/5298
     "backports.strenum"
@@ -96,8 +104,5 @@ buildPythonPackage {
       # elftools.common.exceptions.ELFError: Magic number does not match
       lib.systems.inspect.patterns.isDarwin
     ];
-    # Incompatible with the openvino currently shipped in nixpkgs:
-    #   auto-patchelf could not satisfy dependency libopenvino.so.2620
-    broken = true;
   };
 }
