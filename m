From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.onnxruntime: symlink bundled libraries to onnxruntime
Date: Wed, 14 Oct 2026 12:35:02 +0000
Message-ID: <573995.patch.7fa14a1410b7@nixpkgs.nixlore.dev>
In-Reply-To: <573995@nixpkgs.nixlore.dev>
References: <573995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573995/commits/7fa14a1410b7970334aa094692bae24c8d3472cf
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With CUDA the package shrinks from 428MB to 48MB.

Assisted-by: Claude:claude-opus-5-5
---
 .../python-modules/onnxruntime/default.nix            | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/onnxruntime/default.nix b/pkgs/development/python-modules/onnxruntime/default.nix
index 3e33769956f1..31104a936ea6 100644
--- a/pkgs/development/python-modules/onnxruntime/default.nix
+++ b/pkgs/development/python-modules/onnxruntime/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
+  python,
   onnxruntime,
   autoPatchelfHook,
 
@@ -80,6 +81,16 @@ buildPythonPackage {
     ++ lib.optionals stdenv.hostPlatform.isLinux [ openvino ]
   );
 
+  # Point the bundled copies at onnxruntime's, which is already a runtime dependency.
+  postInstall = ''
+    for lib in "$out/${python.sitePackages}"/onnxruntime/capi/libonnxruntime*; do
+      native="${lib.getLib onnxruntime}/lib/$(basename "$lib")"
+      if [[ -f $native ]]; then
+        ln -sf "$native" "$lib"
+      fi
+    done
+  '';
+
   dependencies = [
     coloredlogs
     numpy
