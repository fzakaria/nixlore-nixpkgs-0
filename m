From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] sbt: move to pkgs/by-name
Date: Fri, 14 Aug 2026 21:11:51 +0000
Message-ID: <552788.patch.575b4919e43d@nixpkgs.nixlore.dev>
In-Reply-To: <552788@nixpkgs.nixlore.dev>
References: <552788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552788/commits/575b4919e43dc0986ab2cb9b0ad0b7850a4f6ba1
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only PRs to packages in pkgs/by-name can be merged with the merge bot, so
this is what lets the package's maintainers act on r-ryantm's bumps.

Both callPackage calls took empty argument sets, so no .override interface
changes. simpleBuildTool stays in all-packages.nix, being an alias rather
than a definition.

Assisted-by: Claude Code (Claude Opus 5)
---
 .../sb/sbt-with-scala-native/package.nix      | 39 +++++++++++
 pkgs/by-name/sb/sbt/package.nix               | 68 +++++++++++++++++++
 .../tools/build-managers/sbt/default.nix      | 68 -------------------
 .../tools/build-managers/sbt/scala-native.nix | 39 -----------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 107 insertions(+), 109 deletions(-)
 create mode 100644 pkgs/by-name/sb/sbt-with-scala-native/package.nix
 create mode 100644 pkgs/by-name/sb/sbt/package.nix
 delete mode 100644 pkgs/development/tools/build-managers/sbt/default.nix
 delete mode 100644 pkgs/development/tools/build-managers/sbt/scala-native.nix

diff --git a/pkgs/by-name/sb/sbt-with-scala-native/package.nix b/pkgs/by-name/sb/sbt-with-scala-native/package.nix
new file mode 100644
index 000000000000..012b5507494c
--- /dev/null
+++ b/pkgs/by-name/sb/sbt-with-scala-native/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  sbt,
+  makeWrapper,
+  boehmgc,
+  libunwind,
+  re2,
+  llvmPackages,
+  zlib,
+}:
+
+sbt.overrideAttrs (previousAttrs: {
+  nativeBuildInputs = (previousAttrs.nativeBuildInputs or [ ]) ++ [ makeWrapper ];
+
+  postFixup = (previousAttrs.postFixup or "") + ''
+    wrapProgram $out/bin/sbt \
+      --set CLANG_PATH      "${llvmPackages.clang}/bin/clang" \
+      --set CLANGPP_PATH    "${llvmPackages.clang}/bin/clang" \
+      --set CPATH           "${
+        lib.makeSearchPathOutput "dev" "include" [
+          re2
+          zlib
+          boehmgc
+          libunwind
+          llvmPackages.libcxx
+        ]
+      }/c++/v1" \
+      --set LIBRARY_PATH    "${
+        lib.makeLibraryPath [
+          re2
+          zlib
+          boehmgc
+          libunwind
+          llvmPackages.libcxx
+        ]
+      }" \
+      --set NIX_CFLAGS_LINK "-lc++"
+  '';
+})
diff --git a/pkgs/by-name/sb/sbt/package.nix b/pkgs/by-name/sb/sbt/package.nix
new file mode 100644
index 000000000000..75486f4d0692
--- /dev/null
+++ b/pkgs/by-name/sb/sbt/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  jre,
+  autoPatchelfHook,
+  zlib,
+  ncurses,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sbt";
+  version = "1.12.13";
+
+  src = fetchurl {
+    url = "https://github.com/sbt/sbt/releases/download/v${finalAttrs.version}/sbt-${finalAttrs.version}.tgz";
+    hash = "sha256-gmcpLmAjXGDC0l6ho48lyS1uxHdY1SImNrjB7PCM1ec=";
+  };
+
+  postPatch = ''
+    echo -java-home ${jre.home} >>conf/sbtopts
+  '';
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    stdenv.cc.cc # libstdc++.so.6
+    zlib
+  ];
+
+  propagatedBuildInputs = [
+    # for infocmp
+    ncurses
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/sbt $out/bin
+    cp -ra . $out/share/sbt
+    ln -sT ../share/sbt/bin/sbt $out/bin/sbt
+    ln -sT ../share/sbt/bin/sbtn-${
+      if (stdenv.hostPlatform.isDarwin) then
+        "universal-apple-darwin"
+      else if (stdenv.hostPlatform.isAarch64) then
+        "aarch64-pc-linux"
+      else
+        "x86_64-pc-linux"
+    } $out/bin/sbtn
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://www.scala-sbt.org/";
+    license = lib.licenses.bsd3;
+    sourceProvenance = with lib.sourceTypes; [
+      binaryBytecode
+      binaryNativeCode
+    ];
+    description = "Build tool for Scala, Java and more";
+    maintainers = with lib.maintainers; [
+      kashw2
+    ];
+    platforms = lib.platforms.unix;
+    mainProgram = "sbt";
+  };
+})
diff --git a/pkgs/development/tools/build-managers/sbt/default.nix b/pkgs/development/tools/build-managers/sbt/default.nix
deleted file mode 100644
index 75486f4d0692..000000000000
--- a/pkgs/development/tools/build-managers/sbt/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  jre,
-  autoPatchelfHook,
-  zlib,
-  ncurses,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "sbt";
-  version = "1.12.13";
-
-  src = fetchurl {
-    url = "https://github.com/sbt/sbt/releases/download/v${finalAttrs.version}/sbt-${finalAttrs.version}.tgz";
-    hash = "sha256-gmcpLmAjXGDC0l6ho48lyS1uxHdY1SImNrjB7PCM1ec=";
-  };
-
-  postPatch = ''
-    echo -java-home ${jre.home} >>conf/sbtopts
-  '';
-
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    stdenv.cc.cc # libstdc++.so.6
-    zlib
-  ];
-
-  propagatedBuildInputs = [
-    # for infocmp
-    ncurses
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/sbt $out/bin
-    cp -ra . $out/share/sbt
-    ln -sT ../share/sbt/bin/sbt $out/bin/sbt
-    ln -sT ../share/sbt/bin/sbtn-${
-      if (stdenv.hostPlatform.isDarwin) then
-        "universal-apple-darwin"
-      else if (stdenv.hostPlatform.isAarch64) then
-        "aarch64-pc-linux"
-      else
-        "x86_64-pc-linux"
-    } $out/bin/sbtn
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://www.scala-sbt.org/";
-    license = lib.licenses.bsd3;
-    sourceProvenance = with lib.sourceTypes; [
-      binaryBytecode
-      binaryNativeCode
-    ];
-    description = "Build tool for Scala, Java and more";
-    maintainers = with lib.maintainers; [
-      kashw2
-    ];
-    platforms = lib.platforms.unix;
-    mainProgram = "sbt";
-  };
-})
diff --git a/pkgs/development/tools/build-managers/sbt/scala-native.nix b/pkgs/development/tools/build-managers/sbt/scala-native.nix
deleted file mode 100644
index 012b5507494c..000000000000
--- a/pkgs/development/tools/build-managers/sbt/scala-native.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  sbt,
-  makeWrapper,
-  boehmgc,
-  libunwind,
-  re2,
-  llvmPackages,
-  zlib,
-}:
-
-sbt.overrideAttrs (previousAttrs: {
-  nativeBuildInputs = (previousAttrs.nativeBuildInputs or [ ]) ++ [ makeWrapper ];
-
-  postFixup = (previousAttrs.postFixup or "") + ''
-    wrapProgram $out/bin/sbt \
-      --set CLANG_PATH      "${llvmPackages.clang}/bin/clang" \
-      --set CLANGPP_PATH    "${llvmPackages.clang}/bin/clang" \
-      --set CPATH           "${
-        lib.makeSearchPathOutput "dev" "include" [
-          re2
-          zlib
-          boehmgc
-          libunwind
-          llvmPackages.libcxx
-        ]
-      }/c++/v1" \
-      --set LIBRARY_PATH    "${
-        lib.makeLibraryPath [
-          re2
-          zlib
-          boehmgc
-          libunwind
-          llvmPackages.libcxx
-        ]
-      }" \
-      --set NIX_CFLAGS_LINK "-lc++"
-  '';
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 17754b9aa31d..73b8bbf77c3b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5289,8 +5289,6 @@ with pkgs;
     buildDocs = false;
   };
 
-  sbt = callPackage ../development/tools/build-managers/sbt { };
-  sbt-with-scala-native = callPackage ../development/tools/build-managers/sbt/scala-native.nix { };
   simpleBuildTool = sbt;
 
   shake =
