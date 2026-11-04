From: "Graham J. Norris" <oss@grahamjnorris.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] scnlib: init at 4.0.1
Date: Wed, 04 Nov 2026 05:38:48 +0000
Message-ID: <582999.patch.e1158b291c76@nixpkgs.nixlore.dev>
In-Reply-To: <582999@nixpkgs.nixlore.dev>
References: <582999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582999/commits/e1158b291c769cdd433ddc49d226f71152a06977
X-GitHub-Login: grahamnorris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[scnlib](https://github.com/eliaskosunen/scnlib) is an implementation
of scanf for modern C++.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sc/scnlib/package.nix | 74 ++++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/sc/scnlib/package.nix

diff --git a/pkgs/by-name/sc/scnlib/package.nix b/pkgs/by-name/sc/scnlib/package.nix
new file mode 100644
index 000000000000..fdc473e902b3
--- /dev/null
+++ b/pkgs/by-name/sc/scnlib/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch2,
+  cmake,
+  fast-float,
+  gtest,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "scnlib";
+  version = "4.0.1";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "eliaskosunen";
+    repo = "scnlib";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qEZAWhtvhKMkh7fk1yD17ErWGCpztEs0seV4AkBOy1I=";
+  };
+
+  patches = [
+    # Fix build against fast_float >= 7 (chars_format became an enum class)
+    # https://github.com/eliaskosunen/scnlib/commit/144a590f6c7861101579069e89dfb1db0ddfec25
+    (fetchpatch2 {
+      name = "scnlib-fix-newer-fast-float.patch";
+      url = "https://github.com/eliaskosunen/scnlib/commit/144a590f6c7861101579069e89dfb1db0ddfec25.patch?full_index=1";
+      includes = [ "src/scn/impl.cpp" ];
+      hash = "sha256-Z2or3xiu3NHHvgnO9Jen7yCv921Ls4SRPQ1URQPc3yQ=";
+    })
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ cmake ];
+
+  # scn-config.cmake calls find_dependency(FastFloat)
+  propagatedBuildInputs = [ fast-float ];
+
+  checkInputs = [ gtest ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "SCN_INSTALL" true)
+    (lib.cmakeBool "SCN_TESTS" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "SCN_EXAMPLES" false)
+    (lib.cmakeBool "SCN_DOCS" false)
+    (lib.cmakeBool "SCN_BENCHMARKS" false)
+    (lib.cmakeBool "SCN_BENCHMARKS_BUILDTIME" false)
+    (lib.cmakeBool "SCN_BENCHMARKS_BINARYSIZE" false)
+    (lib.cmakeBool "SCN_PEDANTIC" false)
+    (lib.cmakeBool "SCN_USE_EXTERNAL_FAST_FLOAT" true)
+    (lib.cmakeBool "SCN_USE_EXTERNAL_GTEST" true)
+  ];
+
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Modern C++ library for replacing scanf and std::istream";
+    homepage = "https://scnlib.dev";
+    changelog = "https://github.com/eliaskosunen/scnlib/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ grahamnorris ];
+    platforms = lib.platforms.all;
+  };
+})
