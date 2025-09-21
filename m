From: "Moinak Bhattacharyya" <moinakb001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clang-tools: add python tools like clang-format-diff to clang-tools
Date: Sun, 21 Sep 2025 00:52:59 +0000
Message-ID: <444818.patch.9f63884d844c@nixpkgs.nixlore.dev>
In-Reply-To: <444818@nixpkgs.nixlore.dev>
References: <444818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444818/commits/9f63884d844c7593fdcd5e82ddcc87f03dfc4241
X-GitHub-Login: moinakb001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/clang-tools/default.nix           | 6 ++++++
 pkgs/development/compilers/llvm/common/clang/default.nix    | 1 +
 2 files changed, 7 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/clang-tools/default.nix b/pkgs/development/compilers/llvm/common/clang-tools/default.nix
index cae95a4a33ea..6ffb2e3490ba 100644
--- a/pkgs/development/compilers/llvm/common/clang-tools/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang-tools/default.nix
@@ -23,6 +23,12 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $out/bin
 
+    for script in ${clang-unwrapped.python}/share/clang/* ${clang-unwrapped.python}/bin/*; do
+      if [[ -x "$script" ]]; then
+        ln -s $script $out/bin/$(basename "$script" .py)
+      fi
+    done
+
     for toolPath in ${clang-unwrapped}/bin/clangd ${clang-unwrapped}/bin/clang-*; do
       toolName=$(basename "$toolPath")
 
diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
index aca810bce2bc..e3ef79039539 100644
--- a/pkgs/development/compilers/llvm/common/clang/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang/default.nix
@@ -166,6 +166,7 @@ stdenv.mkDerivation (
     ''
     + ''
       patchShebangs $python/bin
+      patchShebangs $python/share/clang/
 
       mkdir -p $dev/bin
       cp bin/clang-tblgen $dev/bin
