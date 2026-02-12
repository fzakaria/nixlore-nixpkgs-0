From: "mulatta" <67085791+mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch: fix UB causing SIGTRAP on aarch64-darwin MPS
Date: Thu, 12 Feb 2026 15:22:29 +0000
Message-ID: <489817.patch.66589b56c7bf@nixpkgs.nixlore.dev>
In-Reply-To: <489817@nixpkgs.nixlore.dev>
References: <489817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489817/commits/66589b56c7bfbc8406f2c8997868cc19d80379c2
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torch/source/default.nix   |  9 ++++++
 .../torch/source/fix-vector-reserve-ub.patch  | 32 +++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/torch/source/fix-vector-reserve-ub.patch

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index b7504df075d1..69fea9689085 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -302,6 +302,15 @@ buildPythonPackage.override { inherit stdenv; } rec {
 
   patches = [
     ./clang19-template-warning.patch
+
+    # Fix UB: std::vector::reserve() followed by operator[] access beyond size().
+    # reserve() only allocates capacity without changing size, so operator[] past
+    # size() is undefined behavior. nixpkgs' libc++ hardening
+    # (_LIBCPP_HARDENING_MODE_EXTENSIVE) catches this at runtime via
+    # __builtin_trap(), causing SIGTRAP (exit code 133) on aarch64-darwin MPS.
+    # Affects: aten/src/ATen/native/mps/operations/Shape.mm (MPS cat op)
+    #          aten/src/ATen/native/CPUBlas.cpp (brgemm, not triggered on darwin)
+    ./fix-vector-reserve-ub.patch
   ]
   ++ lib.optionals cudaSupport [
     ./fix-cmake-cuda-toolkit.patch
diff --git a/pkgs/development/python-modules/torch/source/fix-vector-reserve-ub.patch b/pkgs/development/python-modules/torch/source/fix-vector-reserve-ub.patch
new file mode 100644
index 000000000000..6de1aa5e02b6
--- /dev/null
+++ b/pkgs/development/python-modules/torch/source/fix-vector-reserve-ub.patch
@@ -0,0 +1,32 @@
+Fix UB: vector::reserve() followed by operator[] access
+
+reserve() only sets capacity, not size. Accessing elements via operator[]
+beyond size() is undefined behavior. With libc++ hardening
+(_LIBCPP_HARDENING_MODE_EXTENSIVE), this triggers __builtin_trap().
+
+Use resize() instead, which sets both capacity and size.
+
+diff --git a/aten/src/ATen/native/CPUBlas.cpp b/aten/src/ATen/native/CPUBlas.cpp
+--- a/aten/src/ATen/native/CPUBlas.cpp
++++ b/aten/src/ATen/native/CPUBlas.cpp
+@@ -1086,7 +1086,7 @@
+     // Create a scratchpad buffer for the brgemm execution
+     scratchpad = std::vector<uint8_t>(brg.get_scratchpad_size());
+     // Prepare default vector of pairs of tensors A and B offsets for each batch.
+-    A_B_offsets.reserve(1);
++    A_B_offsets.resize(1);
+     A_B_offsets[0] = std::make_pair(0, 0);
+   }
+   dnnl::ukernel::brgemm brg;
+diff --git a/aten/src/ATen/native/mps/operations/Shape.mm b/aten/src/ATen/native/mps/operations/Shape.mm
+--- a/aten/src/ATen/native/mps/operations/Shape.mm
++++ b/aten/src/ATen/native/mps/operations/Shape.mm
+@@ -271,7 +271,7 @@
+     auto cachedGraph = LookUpOrCreateCachedGraph<CachedGraph>(key, [&](auto mpsGraph, auto newCachedGraph) {
+       auto len_tensor_array = inputs.size() - skipped_tensor_indices.size();
+       std::vector<MPSGraphTensor*> castInputTensors(len_tensor_array);
+-      newCachedGraph->inputTensors_.reserve(len_tensor_array);
++      newCachedGraph->inputTensors_.resize(len_tensor_array);
+
+       for (const auto idx : c10::irange(len_tensor_array)) {
+         const Tensor& tensor = input_tensors[idx];
