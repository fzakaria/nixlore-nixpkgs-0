From: "LCS-Dev" <xtremexspc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_23.{llvm,clang,lldb}-manpages: fix build
Date: Sat, 26 Sep 2026 19:30:39 +0000
Message-ID: <567225.patch.81d50b84871c@nixpkgs.nixlore.dev>
In-Reply-To: <567225@nixpkgs.nixlore.dev>
References: <567225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567225/commits/81d50b84871c36f06c96a2c1fc3a8d5db1bae094
X-GitHub-Login: LCS-Dev-Ergos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From LLVM 23 on, every Sphinx configuration in the monorepo imports the shared `llvm_sphinx` module from utils/docs. CMake adds that directory to PYTHONPATH relative to LLVM_MAIN_SRC_DIR, which does not lead to the monorepo in these builds, so sphinx-build fails with "No module named 'llvm_sphinx'". Put it on PYTHONPATH ourselves.

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/development/compilers/llvm/common/clang/default.nix | 8 ++++++++
 pkgs/development/compilers/llvm/common/lldb/default.nix  | 8 ++++++++
 pkgs/development/compilers/llvm/common/llvm/default.nix  | 8 ++++++++
 3 files changed, 24 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
index dce11c11eb5a..a46ce1074209 100644
--- a/pkgs/development/compilers/llvm/common/clang/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang/default.nix
@@ -262,4 +262,12 @@ stdenv.mkDerivation (
       homepage = "https://github.com/llvm/llvm-project";
     };
   }
+  // lib.optionalAttrs (enableManpages && lib.versionAtLeast release_version "23") {
+    # From LLVM 23 on, every Sphinx configuration imports the shared `llvm_sphinx`
+    # module from utils/docs. CMake only adds it to PYTHONPATH relative to
+    # LLVM_MAIN_SRC_DIR, which does not lead to the monorepo in these builds.
+    preBuild = lib.optionalString (monorepoSrc != null) ''
+      export PYTHONPATH="${monorepoSrc}/utils/docs''${PYTHONPATH:+:$PYTHONPATH}"
+    '';
+  }
 )
diff --git a/pkgs/development/compilers/llvm/common/lldb/default.nix b/pkgs/development/compilers/llvm/common/lldb/default.nix
index ec43ac177fce..c5db16b2af19 100644
--- a/pkgs/development/compilers/llvm/common/lldb/default.nix
+++ b/pkgs/development/compilers/llvm/common/lldb/default.nix
@@ -239,4 +239,12 @@ stdenv.mkDerivation (
       homepage = "https://github.com/llvm/llvm-project";
     };
   }
+  // lib.optionalAttrs (enableManpages && lib.versionAtLeast release_version "23") {
+    # From LLVM 23 on, every Sphinx configuration imports the shared `llvm_sphinx`
+    # module from utils/docs. CMake only adds it to PYTHONPATH relative to
+    # LLVM_MAIN_SRC_DIR, which does not lead to the monorepo in these builds.
+    preBuild = lib.optionalString (monorepoSrc != null) ''
+      export PYTHONPATH="${monorepoSrc}/utils/docs''${PYTHONPATH:+:$PYTHONPATH}"
+    '';
+  }
 )
diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index 6bde3d2a6d9c..40b61912d533 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -670,4 +670,12 @@ stdenv.mkDerivation (
       homepage = "https://github.com/llvm/llvm-project";
     };
   }
+  // lib.optionalAttrs (enableManpages && lib.versionAtLeast release_version "23") {
+    # From LLVM 23 on, every Sphinx configuration imports the shared `llvm_sphinx`
+    # module from utils/docs. CMake only adds it to PYTHONPATH relative to
+    # LLVM_MAIN_SRC_DIR, which does not lead to the monorepo in these builds.
+    preBuild = lib.optionalString (monorepoSrc != null) ''
+      export PYTHONPATH="${monorepoSrc}/utils/docs''${PYTHONPATH:+:$PYTHONPATH}"
+    '';
+  }
 )
