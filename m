From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/32] libcxxrt: move to pkgs/by-name
Date: Sat, 17 Jan 2026 00:06:38 +0000
Message-ID: <480855.patch.afc6abd35217@nixpkgs.nixlore.dev>
In-Reply-To: <480855@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855/commits/afc6abd352172396402c53468ab302e439cc917c
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/li/libcxxrt/package.nix          | 57 +++++++++++++++++++
 .../libraries/libcxxrt/default.nix            | 50 ----------------
 pkgs/top-level/all-packages.nix               |  8 ---
 3 files changed, 57 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/by-name/li/libcxxrt/package.nix
 delete mode 100644 pkgs/development/libraries/libcxxrt/default.nix

diff --git a/pkgs/by-name/li/libcxxrt/package.nix b/pkgs/by-name/li/libcxxrt/package.nix
new file mode 100644
index 000000000000..aee1dcb01ff5
--- /dev/null
+++ b/pkgs/by-name/li/libcxxrt/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  overrideCC,
+  buildPackages,
+  stdenv' ?
+    if stdenv.hostPlatform.useLLVM or false then
+      overrideCC stdenv buildPackages.llvmPackages.tools.clangNoLibcxx
+    else
+      stdenv,
+  fetchFromGitHub,
+  cmake,
+  unstableGitUpdater,
+}:
+
+stdenv'.mkDerivation {
+  pname = "libcxxrt";
+  version = "4.0.10-unstable-2025-02-25";
+
+  src = fetchFromGitHub {
+    owner = "libcxxrt";
+    repo = "libcxxrt";
+    rev = "a6f71cbc3a1e1b8b9df241e081fa0ffdcde96249";
+    sha256 = "+oTjU/DgOEIwJebSVkSEt22mJSdeONozB8FfzEiESHU=";
+  };
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.0)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
+  nativeBuildInputs = [ cmake ];
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  installPhase = ''
+    mkdir -p $dev/include $out/lib
+    cp ../src/cxxabi.h $dev/include
+    cp lib/libcxxrt${stdenv'.hostPlatform.extensions.library} $out/lib
+  '';
+
+  passthru = {
+    libName = "cxxrt";
+    updateScript = unstableGitUpdater { };
+  };
+
+  meta = {
+    homepage = "https://github.com/libcxxrt/libcxxrt";
+    description = "Implementation of the Code Sourcery C++ ABI";
+    maintainers = with lib.maintainers; [ qyliss ];
+    platforms = lib.platforms.all;
+    license = lib.licenses.bsd2;
+  };
+}
diff --git a/pkgs/development/libraries/libcxxrt/default.nix b/pkgs/development/libraries/libcxxrt/default.nix
deleted file mode 100644
index 228106ac5caf..000000000000
--- a/pkgs/development/libraries/libcxxrt/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  unstableGitUpdater,
-}:
-
-stdenv.mkDerivation {
-  pname = "libcxxrt";
-  version = "4.0.10-unstable-2025-02-25";
-
-  src = fetchFromGitHub {
-    owner = "libcxxrt";
-    repo = "libcxxrt";
-    rev = "a6f71cbc3a1e1b8b9df241e081fa0ffdcde96249";
-    sha256 = "+oTjU/DgOEIwJebSVkSEt22mJSdeONozB8FfzEiESHU=";
-  };
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 3.0)" "cmake_minimum_required(VERSION 3.10)"
-  '';
-
-  nativeBuildInputs = [ cmake ];
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  installPhase = ''
-    mkdir -p $dev/include $out/lib
-    cp ../src/cxxabi.h $dev/include
-    cp lib/libcxxrt${stdenv.hostPlatform.extensions.library} $out/lib
-  '';
-
-  passthru = {
-    libName = "cxxrt";
-    updateScript = unstableGitUpdater { };
-  };
-
-  meta = {
-    homepage = "https://github.com/libcxxrt/libcxxrt";
-    description = "Implementation of the Code Sourcery C++ ABI";
-    maintainers = with lib.maintainers; [ qyliss ];
-    platforms = lib.platforms.all;
-    license = lib.licenses.bsd2;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d4d5362cfbba..8b846dff7d42 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7135,14 +7135,6 @@ with pkgs;
 
   libchipcard = callPackage ../development/libraries/aqbanking/libchipcard.nix { };
 
-  libcxxrt = callPackage ../development/libraries/libcxxrt {
-    stdenv =
-      if stdenv.hostPlatform.useLLVM or false then
-        overrideCC stdenv buildPackages.llvmPackages.tools.clangNoLibcxx
-      else
-        stdenv;
-  };
-
   libdbiDriversBase = libdbiDrivers.override {
     libmysqlclient = null;
     sqlite = null;
