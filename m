From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libmixed: init at 2.4.1
Date: Fri, 30 Oct 2026 05:29:52 +0000
Message-ID: <580810.patch.7c99d3bb7d2c@nixpkgs.nixlore.dev>
In-Reply-To: <580810@nixpkgs.nixlore.dev>
References: <580810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580810/commits/7c99d3bb7d2cbf9b84f3cd40ece58413c0b2f107
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../li/libmixed/fix-int32-conversion.patch    | 28 +++++++
 pkgs/by-name/li/libmixed/package.nix          | 79 +++++++++++++++++++
 2 files changed, 107 insertions(+)
 create mode 100644 pkgs/by-name/li/libmixed/fix-int32-conversion.patch
 create mode 100644 pkgs/by-name/li/libmixed/package.nix

diff --git a/pkgs/by-name/li/libmixed/fix-int32-conversion.patch b/pkgs/by-name/li/libmixed/fix-int32-conversion.patch
new file mode 100644
index 000000000000..1b9a0e27eb55
--- /dev/null
+++ b/pkgs/by-name/li/libmixed/fix-int32-conversion.patch
@@ -0,0 +1,28 @@
+Fix undefined behavior in mixed_to_int32 and mixed_to_uint32.
+
+Both conditional expressions mix integer and float operands, so they
+have type float.  INT32_MAX and UINT32_MAX are then rounded up to 2^31
+and 2^32, and converting them back is out of range, which is undefined
+behavior.  Clang folds it to garbage, and the int32 and uint32 encoding
+tests fail on aarch64-darwin.  Cast the in-range branch to the integer
+type instead.  For uint32, also add the offset in double, because in
+float the largest sample below 1 plus 1 rounds up to 2.
+
+--- a/src/mixed_encoding.h
++++ b/src/mixed_encoding.h
+@@ -127,13 +127,13 @@
+ __attribute__((always_inline))
+ MIXED_EXPORT inline int32_t mixed_to_int32(float sample){
+   return (1.0f<=sample)? INT32_MAX
+-    : (-1.0f<=sample)? sample*0x80000000L
++    : (-1.0f<=sample)? (int32_t)(sample*0x80000000L)
+     : INT32_MIN;
+ }
+ 
+ __attribute__((always_inline))
+ MIXED_EXPORT inline uint32_t mixed_to_uint32(float sample){
+   return (1.0f<=sample)? UINT32_MAX
+-    : (-1.0f<=sample)? (sample+1)*0x80000000L
++    : (-1.0f<=sample)? (uint32_t)((sample+1.0)*0x80000000L)
+     : 0;
+ }
diff --git a/pkgs/by-name/li/libmixed/package.nix b/pkgs/by-name/li/libmixed/package.nix
new file mode 100644
index 000000000000..2473a8c2e26b
--- /dev/null
+++ b/pkgs/by-name/li/libmixed/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  fetchpatch,
+  cmake,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libmixed";
+  version = "2.4.1";
+
+  src = fetchFromCodeberg {
+    owner = "shirakumo";
+    repo = "libmixed";
+    tag = finalAttrs.version;
+    hash = "sha256-eevMZt2w4+asFJNd/mMDXHTXUufqCnl7XoiWMHKifJI=";
+  };
+
+  patches = [
+    # Fix build on Darwin, which has no malloc.h
+    (fetchpatch {
+      url = "https://codeberg.org/shirakumo/libmixed/commit/269dec7e8be293ff91d4ab460afbeba8f638b7f6.patch";
+      hash = "sha256-AoKxeEvduapyc6ncBEtoXSy2G1DQc/kGa0O+dYADcWI=";
+    })
+    (fetchpatch {
+      url = "https://codeberg.org/shirakumo/libmixed/commit/a06371078415c54b45a3f4b57fd9187579647157.patch";
+      includes = [ "CMakeLists.txt" ];
+      hash = "sha256-CUTBqW1DsbVlWvltgbbr9BcKGjQFRdVpq0Eh+PHcfUk=";
+    })
+    (fetchpatch {
+      url = "https://codeberg.org/shirakumo/libmixed/commit/bd124ac136ad9bc17c165298ccc94d6107b6d89f.patch";
+      hash = "sha256-gnD1J7IB8R8+KX9aWpZk66zbO7jrT/d/o5XBfRft2v4=";
+    })
+    # Fix undefined behavior in mixed_to_int32 and mixed_to_uint32
+    ./fix-int32-conversion.patch
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [
+    # Shared library and tests only; examples and docs need extra dependencies
+    (lib.cmakeBool "BUILD_STATIC" false)
+    (lib.cmakeBool "BUILD_EXAMPLES" false)
+    (lib.cmakeBool "BUILD_DOCS" false)
+    (lib.cmakeBool "BUILD_TESTER" finalAttrs.finalPackage.doCheck)
+    # Upstream requires SSE3 by default, which the x86_64 baseline lacks
+    (lib.cmakeBool "BUILD_SIMD" stdenv.hostPlatform.sse3Support)
+  ];
+
+  doCheck = true;
+  checkTarget = "run_tests";
+
+  # Codeberg releases lag behind tags and include -ci builds
+  passthru.updateScript = gitUpdater { allowedVersions = "^[0-9.]+$"; };
+
+  meta = {
+    description = "Low-level audio mixer pipeline library";
+    homepage = "https://shirakumo.org/docs/libmixed/";
+    license = with lib.licenses; [
+      zlib
+      # Bundled libsamplerate
+      bsd2
+      # Bundled pffft
+      bsd3
+    ];
+    maintainers = with lib.maintainers; [ yiyu ];
+    platforms = lib.platforms.unix;
+  };
+})
