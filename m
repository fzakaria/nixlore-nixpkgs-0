From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clazy: migrate to by-name, migrate llvmpackages.stdenv from top-level
Date: Mon, 02 Feb 2026 01:40:46 +0000
Message-ID: <486123.patch.2794daabf96d@nixpkgs.nixlore.dev>
In-Reply-To: <486123@nixpkgs.nixlore.dev>
References: <486123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486123/commits/2794daabf96db909a6259a7cd92c57fbe4bd096f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clazy/package.nix             | 66 ++++++++++++++++++
 .../tools/analysis/clazy/default.nix          | 67 -------------------
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 66 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/by-name/cl/clazy/package.nix
 delete mode 100644 pkgs/development/tools/analysis/clazy/default.nix

diff --git a/pkgs/by-name/cl/clazy/package.nix b/pkgs/by-name/cl/clazy/package.nix
new file mode 100644
index 000000000000..82cd0c2efc3d
--- /dev/null
+++ b/pkgs/by-name/cl/clazy/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  fetchFromGitHub,
+  llvmPackages,
+  cmake,
+  makeWrapper,
+  versionCheckHook,
+  gitUpdater,
+}:
+
+llvmPackages.stdenv.mkDerivation (finalAttrs: {
+  pname = "clazy";
+  version = "1.15";
+
+  src = fetchFromGitHub {
+    owner = "KDE";
+    repo = "clazy";
+    tag = finalAttrs.version;
+    hash = "sha256-i/tqH2RHU+LwvMFI8ft92j0i04mQxLVIyrGXlqzMGWs=";
+  };
+
+  buildInputs = [
+    llvmPackages.llvm
+    llvmPackages.libclang
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    makeWrapper
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/clazy \
+      --suffix PATH               : "${llvmPackages.clang}/bin/"                            \
+      --suffix CPATH              : "$(<${llvmPackages.clang}/nix-support/libc-cflags)"     \
+      --suffix CPATH              : "${llvmPackages.clang}/resource-root/include"           \
+      --suffix CPLUS_INCLUDE_PATH : "$(<${llvmPackages.clang}/nix-support/libcxx-cxxflags)" \
+      --suffix CPLUS_INCLUDE_PATH : "$(<${llvmPackages.clang}/nix-support/libc-cflags)"     \
+      --suffix CPLUS_INCLUDE_PATH : "${llvmPackages.clang}/resource-root/include"
+
+    wrapProgram $out/bin/clazy-standalone \
+      --suffix CPATH              : "$(<${llvmPackages.clang}/nix-support/libc-cflags)"     \
+      --suffix CPATH              : "${llvmPackages.clang}/resource-root/include"           \
+      --suffix CPLUS_INCLUDE_PATH : "$(<${llvmPackages.clang}/nix-support/libcxx-cxxflags)" \
+      --suffix CPLUS_INCLUDE_PATH : "$(<${llvmPackages.clang}/nix-support/libc-cflags)"     \
+      --suffix CPLUS_INCLUDE_PATH : "${llvmPackages.clang}/resource-root/include"
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = gitUpdater { };
+  };
+
+  meta = {
+    description = "Qt-oriented static code analyzer based on the Clang framework";
+    homepage = "https://github.com/KDE/clazy";
+    changelog = "https://github.com/KDE/clazy/blob/${finalAttrs.version}/Changelog";
+    license = lib.licenses.lgpl2Plus;
+    maintainers = [ lib.maintainers.cadkin ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/development/tools/analysis/clazy/default.nix b/pkgs/development/tools/analysis/clazy/default.nix
deleted file mode 100644
index 42f38f449283..000000000000
--- a/pkgs/development/tools/analysis/clazy/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  llvmPackages,
-  cmake,
-  makeWrapper,
-  versionCheckHook,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "clazy";
-  version = "1.15";
-
-  src = fetchFromGitHub {
-    owner = "KDE";
-    repo = "clazy";
-    tag = finalAttrs.version;
-    hash = "sha256-i/tqH2RHU+LwvMFI8ft92j0i04mQxLVIyrGXlqzMGWs=";
-  };
-
-  buildInputs = [
-    llvmPackages.llvm
-    llvmPackages.libclang
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    makeWrapper
-  ];
-
-  postInstall = ''
-    wrapProgram $out/bin/clazy \
-      --suffix PATH               : "${llvmPackages.clang}/bin/"                            \
-      --suffix CPATH              : "$(<${llvmPackages.clang}/nix-support/libc-cflags)"     \
-      --suffix CPATH              : "${llvmPackages.clang}/resource-root/include"           \
-      --suffix CPLUS_INCLUDE_PATH : "$(<${llvmPackages.clang}/nix-support/libcxx-cxxflags)" \
-      --suffix CPLUS_INCLUDE_PATH : "$(<${llvmPackages.clang}/nix-support/libc-cflags)"     \
-      --suffix CPLUS_INCLUDE_PATH : "${llvmPackages.clang}/resource-root/include"
-
-    wrapProgram $out/bin/clazy-standalone \
-      --suffix CPATH              : "$(<${llvmPackages.clang}/nix-support/libc-cflags)"     \
-      --suffix CPATH              : "${llvmPackages.clang}/resource-root/include"           \
-      --suffix CPLUS_INCLUDE_PATH : "$(<${llvmPackages.clang}/nix-support/libcxx-cxxflags)" \
-      --suffix CPLUS_INCLUDE_PATH : "$(<${llvmPackages.clang}/nix-support/libc-cflags)"     \
-      --suffix CPLUS_INCLUDE_PATH : "${llvmPackages.clang}/resource-root/include"
-  '';
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  doInstallCheck = true;
-
-  passthru = {
-    updateScript = gitUpdater { };
-  };
-
-  meta = {
-    description = "Qt-oriented static code analyzer based on the Clang framework";
-    homepage = "https://github.com/KDE/clazy";
-    changelog = "https://github.com/KDE/clazy/blob/${finalAttrs.version}/Changelog";
-    license = lib.licenses.lgpl2Plus;
-    maintainers = [ lib.maintainers.cadkin ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5675f04cf75c..824f41250db5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3635,10 +3635,6 @@ with pkgs;
 
   clang-tools = llvmPackages.clang-tools;
 
-  clazy = callPackage ../development/tools/analysis/clazy {
-    stdenv = llvmPackages.stdenv;
-  };
-
   #Use this instead of stdenv to build with clang
   clangStdenv = if stdenv.cc.isClang then stdenv else lowPrio llvmPackages.stdenv;
   libcxxStdenv = if stdenv.hostPlatform.isDarwin then stdenv else lowPrio llvmPackages.libcxxStdenv;
