From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] heaptrack: migrate to by-name, move out of top-level
Date: Sat, 04 Oct 2025 16:24:55 +0000
Message-ID: <448571.patch.4b0601434916@nixpkgs.nixlore.dev>
In-Reply-To: <448571@nixpkgs.nixlore.dev>
References: <448571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448571/commits/4b0601434916e590cb4d4e85b1761fcae2916191
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heaptrack/package.nix         | 70 +++++++++++++++++
 .../tools/profiling/heaptrack/default.nix     | 75 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 70 insertions(+), 77 deletions(-)
 create mode 100644 pkgs/by-name/he/heaptrack/package.nix
 delete mode 100644 pkgs/development/tools/profiling/heaptrack/default.nix

diff --git a/pkgs/by-name/he/heaptrack/package.nix b/pkgs/by-name/he/heaptrack/package.nix
new file mode 100644
index 000000000000..a663250988f0
--- /dev/null
+++ b/pkgs/by-name/he/heaptrack/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+  makeBinaryWrapper,
+  zlib,
+  boost,
+  libunwind,
+  elfutils,
+  sparsehash,
+  zstd,
+  kdePackages,
+}:
+
+stdenv.mkDerivation {
+  pname = "heaptrack";
+  version = "1.5.0-unstable-2025-07-21";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "sdk";
+    repo = "heaptrack";
+    rev = "9db5d53df554959478575e080648f6854d362faf";
+    hash = "sha256-8NLpp/+PK3wIB5Sx0Z1185DCDQ18zsGj9Wp5YNKgX8E=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.extra-cmake-modules
+    makeBinaryWrapper
+    kdePackages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    zlib
+    boost
+    libunwind
+    sparsehash
+    zstd
+  ]
+  ++ (with kdePackages; [
+    qtbase
+    kio
+    kitemmodels
+    threadweaver
+    kconfigwidgets
+    kcoreaddons
+    kdiagram
+  ])
+
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    elfutils
+  ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    makeWrapper \
+      $out/Applications/KDE/heaptrack_gui.app/Contents/MacOS/heaptrack_gui \
+      $out/bin/heaptrack_gui
+  '';
+
+  meta = with lib; {
+    description = "Heap memory profiler for Linux";
+    homepage = "https://github.com/KDE/heaptrack";
+    license = licenses.lgpl21Plus;
+    mainProgram = "heaptrack_gui";
+    maintainers = with maintainers; [ ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/tools/profiling/heaptrack/default.nix b/pkgs/development/tools/profiling/heaptrack/default.nix
deleted file mode 100644
index e5f6e15696d0..000000000000
--- a/pkgs/development/tools/profiling/heaptrack/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  cmake,
-  extra-cmake-modules,
-  makeBinaryWrapper,
-  zlib,
-  boost,
-  libunwind,
-  elfutils,
-  sparsehash,
-  zstd,
-  qtbase,
-  wrapQtAppsHook,
-  kio,
-  kitemmodels,
-  threadweaver,
-  kconfigwidgets,
-  kcoreaddons,
-  kdiagram,
-}:
-
-stdenv.mkDerivation {
-  pname = "heaptrack";
-  version = "1.5.0-unstable-2025-07-21";
-
-  src = fetchFromGitLab {
-    domain = "invent.kde.org";
-    owner = "sdk";
-    repo = "heaptrack";
-    rev = "9db5d53df554959478575e080648f6854d362faf";
-    hash = "sha256-8NLpp/+PK3wIB5Sx0Z1185DCDQ18zsGj9Wp5YNKgX8E=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    makeBinaryWrapper
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    zlib
-    boost
-    libunwind
-    sparsehash
-    zstd
-    qtbase
-    kio
-    kitemmodels
-    threadweaver
-    kconfigwidgets
-    kcoreaddons
-    kdiagram
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    elfutils
-  ];
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    makeWrapper \
-      $out/Applications/KDE/heaptrack_gui.app/Contents/MacOS/heaptrack_gui \
-      $out/bin/heaptrack_gui
-  '';
-
-  meta = with lib; {
-    description = "Heap memory profiler for Linux";
-    homepage = "https://github.com/KDE/heaptrack";
-    license = licenses.lgpl21Plus;
-    mainProgram = "heaptrack_gui";
-    maintainers = with maintainers; [ ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f9caf1068efe..6edf05ed98b4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3091,8 +3091,6 @@ with pkgs;
     threadsafe = true;
   };
 
-  heaptrack = kdePackages.callPackage ../development/tools/profiling/heaptrack { };
-
   headscale = callPackage ../servers/headscale { };
 
   highlight = callPackage ../tools/text/highlight {
