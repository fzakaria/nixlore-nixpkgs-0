From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] yosys: 0.55 -> 0.58
Date: Sun, 19 Oct 2025 17:08:38 +0000
Message-ID: <453562.patch.82276f1334bc@nixpkgs.nixlore.dev>
In-Reply-To: <453562@nixpkgs.nixlore.dev>
References: <453562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453562/commits/82276f1334bc342ad5f2e16e40195e82aeb259e7
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yosys/fix-clang-build.patch | 41 ---------------------
 pkgs/by-name/yo/yosys/package.nix           | 14 +------
 2 files changed, 2 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/by-name/yo/yosys/fix-clang-build.patch

diff --git a/pkgs/by-name/yo/yosys/fix-clang-build.patch b/pkgs/by-name/yo/yosys/fix-clang-build.patch
deleted file mode 100644
index 63cec283ad65..000000000000
--- a/pkgs/by-name/yo/yosys/fix-clang-build.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-diff --git a/tests/cxxrtl/run-test.sh b/tests/cxxrtl/run-test.sh
-index ee299fc82..595cd3f88 100755
---- a/tests/cxxrtl/run-test.sh
-+++ b/tests/cxxrtl/run-test.sh
-@@ -5,7 +5,7 @@ set -ex
- run_subtest () {
-     local subtest=$1; shift
-
--    ${CC:-gcc} -std=c++11 -O2 -o cxxrtl-test-${subtest} -I../../backends/cxxrtl/runtime test_${subtest}.cc -lstdc++
-+    ${CXX:-gcc} -std=c++11 -O2 -o cxxrtl-test-${subtest} -I../../backends/cxxrtl/runtime test_${subtest}.cc -lstdc++
-     ./cxxrtl-test-${subtest}
- }
-
-@@ -14,4 +14,4 @@ run_subtest value_fuzz
-
- # Compile-only test.
- ../../yosys -p "read_verilog test_unconnected_output.v; select =*; proc; clean; write_cxxrtl cxxrtl-test-unconnected_output.cc"
--${CC:-gcc} -std=c++11 -c -o cxxrtl-test-unconnected_output -I../../backends/cxxrtl/runtime cxxrtl-test-unconnected_output.cc
-+${CXX:-gcc} -std=c++11 -c -o cxxrtl-test-unconnected_output -I../../backends/cxxrtl/runtime cxxrtl-test-unconnected_output.cc
-diff --git a/tests/fmt/run-test.sh b/tests/fmt/run-test.sh
-index 998047f83..2a4a59f01 100644
---- a/tests/fmt/run-test.sh
-+++ b/tests/fmt/run-test.sh
-@@ -51,7 +51,7 @@ test_cxxrtl () {
- 	local subtest=$1; shift
-
- 	../../yosys -p "read_verilog ${subtest}.v; proc; clean; write_cxxrtl -print-output std::cerr yosys-${subtest}.cc"
--	${CC:-gcc} -std=c++11 -o yosys-${subtest} -I../../backends/cxxrtl/runtime ${subtest}_tb.cc -lstdc++
-+	${CXX:-gcc} -std=c++11 -o yosys-${subtest} -I../../backends/cxxrtl/runtime ${subtest}_tb.cc -lstdc++
- 	./yosys-${subtest} 2>yosys-${subtest}.log
- 	iverilog -o iverilog-${subtest} ${subtest}.v ${subtest}_tb.v
- 	./iverilog-${subtest} |grep -v '\$finish called' >iverilog-${subtest}.log
-@@ -69,7 +69,7 @@ diff iverilog-always_full.log iverilog-always_full-1.log
-
- ../../yosys -p "read_verilog display_lm.v" >yosys-display_lm.log
- ../../yosys -p "read_verilog display_lm.v; write_cxxrtl yosys-display_lm.cc"
--${CC:-gcc} -std=c++11 -o yosys-display_lm_cc -I../../backends/cxxrtl/runtime display_lm_tb.cc -lstdc++
-+${CXX:-gcc} -std=c++11 -o yosys-display_lm_cc -I../../backends/cxxrtl/runtime display_lm_tb.cc -lstdc++
- ./yosys-display_lm_cc >yosys-display_lm_cc.log
- for log in yosys-display_lm.log yosys-display_lm_cc.log; do
- 	grep "^%l: \\\\bot\$" "$log"
diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
index 477b3cebdfa4..9eab3516826c 100644
--- a/pkgs/by-name/yo/yosys/package.nix
+++ b/pkgs/by-name/yo/yosys/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
 
   # nativeBuildInputs
   bison,
@@ -87,13 +86,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "yosys";
-  version = "0.55";
+  version = "0.58";
 
   src = fetchFromGitHub {
     owner = "YosysHQ";
     repo = "yosys";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GddNbAtH5SPm7KTa5kCm/vGq4xOczx+jCnOSQl55gUI=";
+    hash = "sha256-UAivGDi7omNTS5Qb9Yx8vMiAzbu7ezR8sa/8dag3AlY=";
     fetchSubmodules = true;
     leaveDotGit = true;
     postFetch = ''
@@ -135,16 +134,7 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
   patches = [
-    # Backport fix amaranth code compilation
-    # TODO remove when updating to 0.56
-    # https://github.com/YosysHQ/yosys/pull/5182
-    (fetchpatch2 {
-      name = "treat-zero-width-constant-as-zero.patch";
-      url = "https://github.com/YosysHQ/yosys/commit/478b6a2b3fbab0fd4097b841914cbe8bb9f67268.patch";
-      hash = "sha256-KeLoZfkXMk2KIPN9XBQdqWqohywQONlWUIvrGwgphKs=";
-    })
     ./plugin-search-dirs.patch
-    ./fix-clang-build.patch
   ];
 
   postPatch = ''
