From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 74/78] torch: add libdrm for ROCm 10
Date: Tue, 27 Oct 2026 04:27:18 +0000
Message-ID: <579527.patch.d1f74636a283@nixpkgs.nixlore.dev>
In-Reply-To: <579527@nixpkgs.nixlore.dev>
References: <579527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579527/commits/d1f74636a283255ded5061f97fcf87c2a73ed95e
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

find_package(Torch) runs Caffe2's LoadHIP, which loads ROCm 10's
rocm_smi-config.cmake; that calls pkg_check_modules(libdrm). Add libdrm
to the ROCm build inputs and propagate its dev output to C++ consumers
through cxxdev, so builds against torch (OpenSplat) find libdrm.pc as
well. cxxdev's propagated-build-inputs is written from plain store
paths, so the default output would not carry the .pc file.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/torch/source/default.nix            | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index cf054210a34b..a2847430166f 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -62,6 +62,7 @@
   openssl,
   numactl,
   llvmPackages,
+  libdrm,
 
   # dependencies
   filelock,
@@ -692,6 +693,7 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
   ++ lib.optionals rocmSupport [
     rocmtoolkit_joined
     rocmPackages.clr # Added separately so setup hook applies
+    libdrm
   ];
 
   dependencies = [
@@ -719,7 +721,13 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
   ];
 
   propagatedCxxBuildInputs =
-    [ ] ++ lib.optionals MPISupport [ mpi ] ++ lib.optionals rocmSupport [ rocmtoolkit_joined ];
+    [ ]
+    ++ lib.optionals MPISupport [ mpi ]
+    ++ lib.optionals rocmSupport [
+      rocmtoolkit_joined
+      # cxxdev records plain store paths, so name the output with libdrm.pc
+      (lib.getDev libdrm)
+    ];
 
   # Tests take a long time and may be flaky, so just sanity-check imports
   doCheck = false;
