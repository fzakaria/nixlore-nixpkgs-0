From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pynvml: modernize
Date: Sun, 04 Oct 2026 06:56:00 +0000
Message-ID: <570080.patch.0abae44b4149@nixpkgs.nixlore.dev>
In-Reply-To: <570080@nixpkgs.nixlore.dev>
References: <570080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570080/commits/0abae44b4149ca123539f22bf3a802fdf4e91e4a
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/pynvml/default.nix         | 21 +++++++++++--------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pynvml/default.nix b/pkgs/development/python-modules/pynvml/default.nix
index 312dd409b9cf..581c0ab8c6ea 100644
--- a/pkgs/development/python-modules/pynvml/default.nix
+++ b/pkgs/development/python-modules/pynvml/default.nix
@@ -6,18 +6,19 @@
   setuptools,
   pytestCheckHook,
   nvidia-ml-py,
-  pynvml,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pynvml";
   version = "13.0.1";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "gpuopenanalytics";
     repo = "pynvml";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-Jwj3cm0l7qR/q5jzwKbD52L7ePYCdzXrYFOceMA776M=";
   };
 
@@ -39,11 +40,13 @@ buildPythonPackage rec {
 
   doCheck = false;
 
-  passthru.tests.tester-nvmlInit = cudaPackages.writeGpuTestPython { libraries = [ pynvml ]; } ''
-    from pynvml_utils import nvidia_smi  # noqa: F401
-    nvsmi = nvidia_smi.getInstance()
-    print(nvsmi.DeviceQuery('memory.free, memory.total'))
-  '';
+  passthru.tests.tester-nvmlInit =
+    cudaPackages.writeGpuTestPython { libraries = [ finalAttrs.finalPackage ]; }
+      ''
+        from pynvml_utils import nvidia_smi  # noqa: F401
+        nvsmi = nvidia_smi.getInstance()
+        print(nvsmi.DeviceQuery('memory.free, memory.total'))
+      '';
 
   meta = {
     description = "Unofficial Python bindings for the NVIDIA Management Library";
@@ -52,4 +55,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.bcdarwin ];
   };
-}
+})
