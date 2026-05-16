From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turingdb: 1.30 -> 1.31
Date: Sat, 16 May 2026 09:45:51 +0000
Message-ID: <520785.patch.0738a4d37dfb@nixpkgs.nixlore.dev>
In-Reply-To: <520785@nixpkgs.nixlore.dev>
References: <520785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520785/commits/0738a4d37dfb14b1a6e02c2e6b8b2c617af6fa9f
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turingdb/package.nix | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tu/turingdb/package.nix b/pkgs/by-name/tu/turingdb/package.nix
index 091b7e8b7cb7..3f842534fed4 100644
--- a/pkgs/by-name/tu/turingdb/package.nix
+++ b/pkgs/by-name/tu/turingdb/package.nix
@@ -4,11 +4,13 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
+  python3,
   gitMinimal,
   bison,
   flex,
   inih,
   minio-cpp,
+  arrow-cpp,
   curl,
   curlpp,
   nlohmann_json,
@@ -26,18 +28,19 @@ let
 in
 turingstdenv.mkDerivation (finalAttrs: {
   pname = "turingdb";
-  version = "1.30";
+  version = "1.31";
 
   src = fetchFromGitHub {
     owner = "turing-db";
     repo = "turingdb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dYggkkuTC+amR/Alz+B1YCNo5kHgmrt/dNLRW5EgaZY=";
+    hash = "sha256-dorRoDWylZo/QRJbqEZOUf+JNHSKCIi/s8wxZ2HwZsI=";
 
     fetchSubmodules = true;
 
     leaveDotGit = true;
     postFetch = ''
+      git -C $out log -1 --format=%H > $out/HEAD_COMMIT_HASH
       git -C $out log -1 --format=%ct > $out/HEAD_COMMIT_TIMESTAMP
       rm -rf $out/.git
     '';
@@ -46,6 +49,20 @@ turingstdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace storage/dump/DumpConfig.h \
       --replace-fail HEAD_COMMIT_TIMESTAMP "$(cat $src/HEAD_COMMIT_TIMESTAMP)"
+
+    substituteInPlace io/parquet/CMakeLists.txt \
+      --replace-fail "Parquet::parquet_static" "Parquet::parquet_shared"
+
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'COMMAND git rev-parse HEAD' 'COMMAND cat HEAD_COMMIT_HASH' \
+      --replace-fail 'COMMAND git show --no-patch --format=%at' 'COMMAND cat HEAD_COMMIT_TIMESTAMP'
+
+    substituteInPlace tools/turingdb/TuringDBTool.cpp \
+      --replace-fail '"turingdb", "1.0"' '"turingdb", "${finalAttrs.version}"'
+
+    for dir in test samples regress fuzz examples; do
+      substituteInPlace CMakeLists.txt --replace-fail "add_subdirectory($dir)" ""
+    done
   '';
 
   strictDeps = true;
@@ -56,9 +73,11 @@ turingstdenv.mkDerivation (finalAttrs: {
     flex
     gitMinimal
     pkg-config
+    python3
   ];
 
   buildInputs = [
+    arrow-cpp
     curl
     curlpp
     faiss
