From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redumper: fix build on darwin
Date: Tue, 24 Nov 2026 07:07:25 +0000
Message-ID: <592452.patch.8cbd74eda5e7@nixpkgs.nixlore.dev>
In-Reply-To: <592452@nixpkgs.nixlore.dev>
References: <592452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592452/commits/8cbd74eda5e7cf78efffefd7a0f0ebb308c875d9
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 ...undle-libcxx-only-with-llvm-lib-path.patch | 26 +++++++++++++++++++
 pkgs/by-name/re/redumper/package.nix          |  3 +++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/re/redumper/bundle-libcxx-only-with-llvm-lib-path.patch

diff --git a/pkgs/by-name/re/redumper/bundle-libcxx-only-with-llvm-lib-path.patch b/pkgs/by-name/re/redumper/bundle-libcxx-only-with-llvm-lib-path.patch
new file mode 100644
index 000000000000..3c22d17b1330
--- /dev/null
+++ b/pkgs/by-name/re/redumper/bundle-libcxx-only-with-llvm-lib-path.patch
@@ -0,0 +1,26 @@
+From 3ea78e3460ea38cc1686644417a7467d3ee26555 Mon Sep 17 00:00:00 2001
+From: Rafael Ieda <git@ieda.me>
+Date: Tue, 24 Nov 2026 03:34:36 -0300
+Subject: [PATCH] Only bundle libc++ on macOS when LLVM_LIB_PATH is set
+
+---
+ CMakeLists.txt | 3 ++-
+ 1 file changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 046b7c2..428332d 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -255,7 +255,8 @@ endif()
+ install(TARGETS redumper DESTINATION "bin")
+ 
+ # bundle LLVM libc++ for C++20 support (system libc++ is too old, static linking not allowed on macOS)
+-if(REDUMPER_TARGET_MACOS)
++# LLVM_LIB_PATH is set by the macOS toolchain files, builds without them use the libc++ they link to
++if(REDUMPER_TARGET_MACOS AND LLVM_LIB_PATH)
+     set_target_properties(redumper PROPERTIES INSTALL_RPATH "@executable_path/../lib")
+     
+     install(FILES
+-- 
+2.56.0
+
diff --git a/pkgs/by-name/re/redumper/package.nix b/pkgs/by-name/re/redumper/package.nix
index 396c93f6c5ae..679e2cb98a18 100644
--- a/pkgs/by-name/re/redumper/package.nix
+++ b/pkgs/by-name/re/redumper/package.nix
@@ -25,6 +25,9 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
+    # Don't bundle Homebrew's libc++ on darwin, nixpkgs links its own
+    # https://github.com/superg/redumper/pull/485
+    ./bundle-libcxx-only-with-llvm-lib-path.patch
   ];
 
   nativeBuildInputs = [
