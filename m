From: "Samuel Holland" <samuel@sholland.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvino: Enable CPU plugin on other architectures
Date: Fri, 25 Jul 2025 22:33:00 +0000
Message-ID: <428463.patch.154cac2c9a73@nixpkgs.nixlore.dev>
In-Reply-To: <428463@nixpkgs.nixlore.dev>
References: <428463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428463/commits/154cac2c9a73fe8df0d934e51ca8f736b0945974
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "Intel CPU" plugin name is a bit misleading, as the same plugin is
required to run models on the CPU on other architectures. On AArch64 the
plugin uses the ARM Compute Library, which needs a small patch to fix
building with LTO enabled in the OpenVino build system.

Closes: https://github.com/NixOS/nixpkgs/issues/388048
---
 pkgs/by-name/op/openvino/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
index 188ff12895e8..7cbd3159299a 100644
--- a/pkgs/by-name/op/openvino/package.nix
+++ b/pkgs/by-name/op/openvino/package.nix
@@ -93,6 +93,10 @@ stdenv.mkDerivation rec {
   ];
 
   postPatch = ''
+    substituteInPlace src/plugins/intel_cpu/thirdparty/ComputeLibrary/SConstruct \
+      --replace-fail 'toolchain_prefix + "ar"' '"${stdenv.cc.cc}/bin/gcc-ar"' \
+      --replace-fail 'toolchain_prefix + "ranlib"' '"${stdenv.cc.cc}/bin/gcc-ranlib"'
+
     mkdir -p temp/tbbbind_${tbbbind_version}
     pushd temp/tbbbind_${tbbbind_version}
     bsdtar -xf ${tbbbind}
@@ -120,7 +124,7 @@ stdenv.mkDerivation rec {
     (cmakeBool "ENABLE_SAMPLES" false)
 
     # features
-    (cmakeBool "ENABLE_INTEL_CPU" stdenv.hostPlatform.isx86_64)
+    (cmakeBool "ENABLE_INTEL_CPU" true)
     (cmakeBool "ENABLE_INTEL_GPU" true)
     (cmakeBool "ENABLE_INTEL_NPU" stdenv.hostPlatform.isx86_64)
     (cmakeBool "ENABLE_JS" false)
