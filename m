From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/35] python3Packages.transformer-engine: skip imports check with cuDNN 9.27 and newer
Date: Sun, 04 Oct 2026 14:25:02 +0000
Message-ID: <570160.patch.59a180fe56c8@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/59a180fe56c873d2190a9c2bb136cefb6672385d
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/transformer-engine/default.nix          | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/transformer-engine/default.nix b/pkgs/development/python-modules/transformer-engine/default.nix
index a7fbb3cf24c3..8aa88ea1484c 100644
--- a/pkgs/development/python-modules/transformer-engine/default.nix
+++ b/pkgs/development/python-modules/transformer-engine/default.nix
@@ -282,7 +282,12 @@ buildPythonPackage.override { stdenv = backendStdenv; } (finalAttrs: {
     # libtransformer_engine.so gets a `DT_NEEDED` on libcuda.so.1, provided by the GPU driver at
     # run time:
     # OSError: libcuda.so.1: cannot open shared object file: No such file or directory
-    || withNcclEp;
+    || withNcclEp
+
+    # libtransformer_engine.so links against libcudnn_engines_runtime_compiled.so, which has a `DT_NEEDED` on
+    # libcuda.so.1 since cuDNN 9.27:
+    # OSError: libcuda.so.1: cannot open shared object file: No such file or directory
+    || lib.versionAtLeast cudaPackages.cudnn.version "9.27";
 
   pythonImportsCheck = [
     "transformer_engine"
