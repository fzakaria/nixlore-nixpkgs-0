From: =?utf-8?q?Sebasti=C3=A1n_Mancilla?= <smancill@smancill.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xeus-cpp: use updated xeus and xeus-zmq packages
Date: Mon, 09 Nov 2026 03:11:41 +0000
Message-ID: <585241.patch.cebd9ffef684@nixpkgs.nixlore.dev>
In-Reply-To: <585241@nixpkgs.nixlore.dev>
References: <585241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585241/commits/cebd9ffef684685008af24c8f9743cbcbd7da5a6
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jupyter-kernels/xeus-cpp/xeus-cpp.nix     | 26 ++-----------------
 1 file changed, 2 insertions(+), 24 deletions(-)

diff --git a/pkgs/applications/editors/jupyter-kernels/xeus-cpp/xeus-cpp.nix b/pkgs/applications/editors/jupyter-kernels/xeus-cpp/xeus-cpp.nix
index ee414f201b0d..48b2ec6f75d2 100644
--- a/pkgs/applications/editors/jupyter-kernels/xeus-cpp/xeus-cpp.nix
+++ b/pkgs/applications/editors/jupyter-kernels/xeus-cpp/xeus-cpp.nix
@@ -39,28 +39,6 @@ let
   useCling = backend == "cling";
   cppInterop = cpp-interop.override { inherit backend; };
 
-  # xeus-cpp 0.10.0 needs newer xeus / xeus-zmq than nixpkgs ships by default.
-  xeus_6 = xeus.overrideAttrs (old: {
-    version = "6.0.5";
-    src = fetchFromGitHub {
-      owner = "jupyter-xeus";
-      repo = "xeus";
-      tag = "6.0.5";
-      hash = "sha256-nbjq4dzrukVsZI6X3lWpr9oCZV5IUu/vkqSNKD7o3vo=";
-    };
-    doCheck = false;
-  });
-
-  xeus_zmq_4 = (xeus-zmq.override { xeus = xeus_6; }).overrideAttrs (old: {
-    version = "4.0.0";
-    src = fetchFromGitHub {
-      owner = "jupyter-xeus";
-      repo = "xeus-zmq";
-      tag = "4.0.0";
-      hash = "sha256-Ux8klPh33XWFu9eu+GTk5ZcqIcoP/GM4/J1uaz9xRHI=";
-    };
-  });
-
   # The interpreter behind CppInterOp must be told where the C/C++ standard
   # library and Clang builtin headers live: there is no system compiler to detect
   # at runtime in the Nix sandbox. We pass this set via CppInterOp's runtime
@@ -96,8 +74,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     cppInterop
-    xeus_6
-    xeus_zmq_4
+    xeus
+    xeus-zmq
     nlohmann_json
     argparse
     pugixml
