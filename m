From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.nvidia-cutlass-dsl-libs-base: fetch the core wheel with hashes.core
Date: Mon, 12 Oct 2026 20:14:46 +0000
Message-ID: <573349.patch.5eeca8855ef3@nixpkgs.nixlore.dev>
In-Reply-To: <573349@nixpkgs.nixlore.dev>
References: <573349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573349/commits/5eeca8855ef385f9d0938564a6ec8b5f72710ea6
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The core wheel's fetcher repeated its hash as a literal, so `hashes.core`
(which prefetch.sh regenerates) was never used, and an update following
prefetch.sh would leave the core wheel on the old hash.

Also drop "cuda-python" from pythonRemoveDeps: the 4.8.0 wheel no longer
requires it.

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 .../python-modules/nvidia-cutlass-dsl-libs-base/default.nix  | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/default.nix b/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/default.nix
index eb6c00121831..6a9da432e017 100644
--- a/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/default.nix
+++ b/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/default.nix
@@ -104,7 +104,7 @@ let
     format = "wheel";
     python = "py3";
     dist = "py3";
-    hash = "sha256-sycW0u0QwYXNu7a1xvyiajETpg5uL+Ti8MsVlmQitiE=";
+    hash = hashes.core;
   };
 in
 buildPythonPackage {
@@ -116,9 +116,6 @@ buildPythonPackage {
   src = fetchLibsWheel "base";
 
   pythonRemoveDeps = [
-    # Only cuda-bindings is needed
-    "cuda-python"
-
     # just a wrapper for cudaPackages.cuda_nvdisasm
     "nvidia-cuda-nvdisasm"
 
