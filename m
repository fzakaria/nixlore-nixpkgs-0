From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/32] mkspiffs: move to pkgs/by-name
Date: Mon, 26 Jan 2026 01:47:29 +0000
Message-ID: <483842.patch.6af66cd010b5@nixpkgs.nixlore.dev>
In-Reply-To: <483842@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842/commits/6af66cd010b526af615890677a2491513da004c3
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/mk/mkspiffs/package.nix        | 58 +++++++++++++++++++++
 pkgs/by-name/mk/mkspiffs/presets.nix        | 23 ++++++++
 pkgs/tools/filesystems/mkspiffs/default.nix | 58 ---------------------
 pkgs/tools/filesystems/mkspiffs/presets.nix | 23 --------
 pkgs/top-level/all-packages.nix             |  4 +-
 5 files changed, 82 insertions(+), 84 deletions(-)
 create mode 100644 pkgs/by-name/mk/mkspiffs/package.nix
 create mode 100644 pkgs/by-name/mk/mkspiffs/presets.nix
 delete mode 100644 pkgs/tools/filesystems/mkspiffs/default.nix
 delete mode 100644 pkgs/tools/filesystems/mkspiffs/presets.nix

diff --git a/pkgs/by-name/mk/mkspiffs/package.nix b/pkgs/by-name/mk/mkspiffs/package.nix
new file mode 100644
index 000000000000..225385887076
--- /dev/null
+++ b/pkgs/by-name/mk/mkspiffs/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkgsBuildHost,
+  versionCheckHook,
+}:
+
+# Changing the variables CPPFLAGS and BUILD_CONFIG_NAME can be done by
+# overriding the same-named attributes. See ./presets.nix for examples.
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mkspiffs";
+  version = "0.2.3";
+
+  src = fetchFromGitHub {
+    owner = "igrr";
+    repo = "mkspiffs";
+    tag = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-oa6Lmo2yb66IjtEKkZyJBgM/p7rdvmrKfgNd2rAM/Lk=";
+  };
+
+  # 1) Fix build for Darwin
+  # 2) Fix cross
+  # 3) Do not run test as part of the buildPhase - the checkPhase will run it as `make test`
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "-arch i386 -arch x86_64" "" \
+      --replace-fail "strip" "${pkgsBuildHost.binutils.targetPrefix}strip" \
+      --replace-fail "dist: test" ""
+  '';
+
+  strictDeps = true;
+
+  buildFlags = [ "dist" ];
+
+  makeFlags = [
+    "VERSION=${finalAttrs.version}"
+    "SPIFFS_VERSION=unknown"
+  ];
+
+  installPhase = ''
+    install -Dm755 -t $out/bin mkspiffs
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Tool to build and unpack SPIFFS images";
+    license = lib.licenses.mit;
+    homepage = "https://github.com/igrr/mkspiffs";
+    maintainers = [ lib.maintainers.haslersn ];
+    platforms = lib.platforms.all;
+    mainProgram = "mkspiffs";
+  };
+})
diff --git a/pkgs/by-name/mk/mkspiffs/presets.nix b/pkgs/by-name/mk/mkspiffs/presets.nix
new file mode 100644
index 000000000000..4bd747c06298
--- /dev/null
+++ b/pkgs/by-name/mk/mkspiffs/presets.nix
@@ -0,0 +1,23 @@
+{ lib, mkspiffs }:
+
+# We provide the same presets as the upstream
+
+lib.mapAttrs
+  (
+    name:
+    { CPPFLAGS }:
+    mkspiffs.overrideAttrs {
+      inherit CPPFLAGS;
+      BUILD_CONFIG_NAME = "-${name}";
+    }
+  )
+  {
+    arduino-esp8266.CPPFLAGS = [
+      "-DSPIFFS_USE_MAGIC_LENGTH=0"
+      "-DSPIFFS_ALIGNED_OBJECT_INDEX_TABLES=1"
+    ];
+
+    arduino-esp32.CPPFLAGS = [ "-DSPIFFS_OBJ_META_LEN=4" ];
+
+    esp-idf.CPPFLAGS = [ "-DSPIFFS_OBJ_META_LEN=4" ];
+  }
diff --git a/pkgs/tools/filesystems/mkspiffs/default.nix b/pkgs/tools/filesystems/mkspiffs/default.nix
deleted file mode 100644
index 225385887076..000000000000
--- a/pkgs/tools/filesystems/mkspiffs/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkgsBuildHost,
-  versionCheckHook,
-}:
-
-# Changing the variables CPPFLAGS and BUILD_CONFIG_NAME can be done by
-# overriding the same-named attributes. See ./presets.nix for examples.
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mkspiffs";
-  version = "0.2.3";
-
-  src = fetchFromGitHub {
-    owner = "igrr";
-    repo = "mkspiffs";
-    tag = finalAttrs.version;
-    fetchSubmodules = true;
-    hash = "sha256-oa6Lmo2yb66IjtEKkZyJBgM/p7rdvmrKfgNd2rAM/Lk=";
-  };
-
-  # 1) Fix build for Darwin
-  # 2) Fix cross
-  # 3) Do not run test as part of the buildPhase - the checkPhase will run it as `make test`
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace-fail "-arch i386 -arch x86_64" "" \
-      --replace-fail "strip" "${pkgsBuildHost.binutils.targetPrefix}strip" \
-      --replace-fail "dist: test" ""
-  '';
-
-  strictDeps = true;
-
-  buildFlags = [ "dist" ];
-
-  makeFlags = [
-    "VERSION=${finalAttrs.version}"
-    "SPIFFS_VERSION=unknown"
-  ];
-
-  installPhase = ''
-    install -Dm755 -t $out/bin mkspiffs
-  '';
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
-
-  meta = {
-    description = "Tool to build and unpack SPIFFS images";
-    license = lib.licenses.mit;
-    homepage = "https://github.com/igrr/mkspiffs";
-    maintainers = [ lib.maintainers.haslersn ];
-    platforms = lib.platforms.all;
-    mainProgram = "mkspiffs";
-  };
-})
diff --git a/pkgs/tools/filesystems/mkspiffs/presets.nix b/pkgs/tools/filesystems/mkspiffs/presets.nix
deleted file mode 100644
index 4bd747c06298..000000000000
--- a/pkgs/tools/filesystems/mkspiffs/presets.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib, mkspiffs }:
-
-# We provide the same presets as the upstream
-
-lib.mapAttrs
-  (
-    name:
-    { CPPFLAGS }:
-    mkspiffs.overrideAttrs {
-      inherit CPPFLAGS;
-      BUILD_CONFIG_NAME = "-${name}";
-    }
-  )
-  {
-    arduino-esp8266.CPPFLAGS = [
-      "-DSPIFFS_USE_MAGIC_LENGTH=0"
-      "-DSPIFFS_ALIGNED_OBJECT_INDEX_TABLES=1"
-    ];
-
-    arduino-esp32.CPPFLAGS = [ "-DSPIFFS_OBJ_META_LEN=4" ];
-
-    esp-idf.CPPFLAGS = [ "-DSPIFFS_OBJ_META_LEN=4" ];
-  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1f5ae14ff430..cd37e2aebe15 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1892,9 +1892,7 @@ with pkgs;
           throw "mesonEmulatorHook may only be added to nativeBuildInputs when the target binaries can't be executed; however you are attempting to use it in a situation where ${stdenv.hostPlatform.config} can execute ${stdenv.targetPlatform.config}. Consider only adding mesonEmulatorHook according to a conditional based canExecute in your package expression."
       );
 
-  mkspiffs = callPackage ../tools/filesystems/mkspiffs { };
-
-  mkspiffs-presets = recurseIntoAttrs (callPackages ../tools/filesystems/mkspiffs/presets.nix { });
+  mkspiffs-presets = recurseIntoAttrs (callPackages ../by-name/mk/mkspiffs/presets.nix { });
 
   mobilizon = callPackage ../servers/mobilizon {
     beamPackages = beam.packages.erlang_27.extend (self: super: { elixir = self.elixir_1_18; });
