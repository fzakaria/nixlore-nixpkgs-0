From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] intel-npu-driver: load compiler from its store path
Date: Sun, 04 Oct 2026 17:55:07 +0000
Message-ID: <570230.patch.0839ff003823@nixpkgs.nixlore.dev>
In-Reply-To: <570230@nixpkgs.nixlore.dev>
References: <570230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570230/commits/0839ff0038235af8c4818faec0fb31faff81639e
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lets the driver find the NPU compiler, which upstream only looks for in
the driver's own lib directory.

Assisted-by: OpenCode (GPT-6.1 Sol)
---
 pkgs/by-name/in/intel-npu-driver/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/in/intel-npu-driver/package.nix b/pkgs/by-name/in/intel-npu-driver/package.nix
index ebfe6d18ba25..405f732d8096 100644
--- a/pkgs/by-name/in/intel-npu-driver/package.nix
+++ b/pkgs/by-name/in/intel-npu-driver/package.nix
@@ -7,6 +7,7 @@
   cmake,
   git,
   level-zero,
+  openvino-intel-npu-compiler,
   pkg-config,
   fetchFromGitHub,
 }:
@@ -46,6 +47,11 @@ stdenv.mkDerivation rec {
   postPatch = ''
     rm third_party/cmake/level-zero.cmake
 
+    # Load the compiler from its store path instead of next to the driver.
+    substituteInPlace umd/level_zero_driver/source/ext/vcl_symbols.hpp \
+      --replace-fail 'getDriverLibDir() /' \
+        'std::filesystem::path("${lib.getLib openvino-intel-npu-compiler}/lib") /'
+
     substituteInPlace third_party/yaml-cpp/CMakeLists.txt --replace-fail \
       "cmake_minimum_required" \
       "# cmake_minimum_required"
