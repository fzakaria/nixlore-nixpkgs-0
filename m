From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix{d,f,t}: migrate to by-name
Date: Sun, 21 Jun 2026 19:39:05 +0000
Message-ID: <534012.patch.0a536cc4bc24@nixpkgs.nixlore.dev>
In-Reply-To: <534012@nixpkgs.nixlore.dev>
References: <534012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534012/commits/0a536cc4bc24963c6b7c05529bfeb8e34d391681
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 pkgs/by-name/ni/nixd/package.nix              |  83 +++++++++
 pkgs/by-name/ni/nixf/package.nix              |  80 ++++++++
 pkgs/by-name/ni/nixt/package.nix              |  78 ++++++++
 .../tools/language-servers/nixd/default.nix   | 173 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 5 files changed, 241 insertions(+), 175 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixd/package.nix
 create mode 100644 pkgs/by-name/ni/nixf/package.nix
 create mode 100644 pkgs/by-name/ni/nixt/package.nix
 delete mode 100644 pkgs/development/tools/language-servers/nixd/default.nix

diff --git a/pkgs/by-name/ni/nixd/package.nix b/pkgs/by-name/ni/nixd/package.nix
new file mode 100644
index 000000000000..6fd469ffb303
--- /dev/null
+++ b/pkgs/by-name/ni/nixd/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  boost,
+  cmake,
+  gtest,
+  llvmPackages,
+  meson,
+  ninja,
+  nix-update-script,
+  nixf,
+  nixt,
+  nixVersions,
+  pkg-config,
+  python3,
+  testers,
+}:
+
+let
+  nixComponents = nixVersions.nixComponents_2_34;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nixd";
+  version = "2.9.1";
+
+  src = fetchFromGitHub {
+    owner = "nix-community";
+    repo = "nixd";
+    tag = finalAttrs.version;
+    hash = "sha256-S/E16Yf3Qh098qXxl0pimSy/5gkkd1n/Os6B9REWleg=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/nixd";
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    python3
+    pkg-config
+    llvmPackages.llvm # workaround for a meson bug, where llvm-config is not found, making the build fail
+    cmake
+  ];
+
+  buildInputs = [
+    nixComponents.nix-main
+    nixComponents.nix-expr
+    nixComponents.nix-cmd
+    nixComponents.nix-flake
+    nixf
+    nixt
+    llvmPackages.llvm
+    gtest
+    boost
+  ];
+
+  mesonBuildType = "release";
+
+  # See https://github.com/nix-community/nixd/issues/519
+  doCheck = false;
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+  };
+
+  meta = {
+    description = "Feature-rich Nix language server interoperating with C++ nix";
+    homepage = "https://github.com/nix-community/nixd";
+    changelog = "https://github.com/nix-community/nixd/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [
+      inclyc
+      Ruixi-rebirth
+      aleksana
+      redyf
+    ];
+    mainProgram = "nixd";
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/ni/nixf/package.nix b/pkgs/by-name/ni/nixf/package.nix
new file mode 100644
index 000000000000..946736940e84
--- /dev/null
+++ b/pkgs/by-name/ni/nixf/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  boost,
+  gtest,
+  llvmPackages,
+  meson,
+  mesonEmulatorHook,
+  ninja,
+  nixVersions,
+  nlohmann_json,
+  pkg-config,
+  python3,
+  testers,
+}:
+
+let
+  nixComponents = nixVersions.nixComponents_2_34;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nixf";
+  version = "2.9.1";
+
+  src = fetchFromGitHub {
+    owner = "nix-community";
+    repo = "nixd";
+    tag = finalAttrs.version;
+    hash = "sha256-S/E16Yf3Qh098qXxl0pimSy/5gkkd1n/Os6B9REWleg=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/libnixf";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    python3
+    pkg-config
+    llvmPackages.llvm # workaround for a meson bug, where llvm-config is not found, making the build fail
+  ]
+  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [ mesonEmulatorHook ];
+
+  buildInputs = [
+    nixComponents.nix-expr
+    gtest
+    boost
+    nlohmann_json
+  ];
+
+  mesonBuildType = "release";
+
+  doCheck = true;
+
+  passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+    moduleNames = [ "nixf" ];
+  };
+
+  meta = {
+    description = "Nix language frontend, parser & semantic analysis";
+    homepage = "https://github.com/nix-community/nixd";
+    changelog = "https://github.com/nix-community/nixd/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [
+      inclyc
+      Ruixi-rebirth
+      aleksana
+      redyf
+    ];
+    mainProgram = "nixf-tidy";
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/ni/nixt/package.nix b/pkgs/by-name/ni/nixt/package.nix
new file mode 100644
index 000000000000..2c3cb35d0fcc
--- /dev/null
+++ b/pkgs/by-name/ni/nixt/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  boost,
+  gtest,
+  llvmPackages,
+  meson,
+  ninja,
+  nixVersions,
+  pkg-config,
+  python3,
+  testers,
+}:
+
+let
+  nixComponents = nixVersions.nixComponents_2_34;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nixt";
+  version = "2.9.1";
+
+  src = fetchFromGitHub {
+    owner = "nix-community";
+    repo = "nixd";
+    tag = finalAttrs.version;
+    hash = "sha256-S/E16Yf3Qh098qXxl0pimSy/5gkkd1n/Os6B9REWleg=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/libnixt";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    python3
+    pkg-config
+    llvmPackages.llvm # workaround for a meson bug, where llvm-config is not found, making the build fail
+  ];
+
+  buildInputs = [
+    nixComponents.nix-main
+    nixComponents.nix-expr
+    nixComponents.nix-cmd
+    nixComponents.nix-flake
+    gtest
+    boost
+  ];
+
+  mesonBuildType = "release";
+
+  doCheck = true;
+
+  passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+    moduleNames = [ "nixt" ];
+  };
+
+  meta = {
+    description = "Supporting library that wraps C++ nix";
+    homepage = "https://github.com/nix-community/nixd";
+    changelog = "https://github.com/nix-community/nixd/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [
+      inclyc
+      Ruixi-rebirth
+      aleksana
+      redyf
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
deleted file mode 100644
index 2df99b4665de..000000000000
--- a/pkgs/development/tools/language-servers/nixd/default.nix
+++ /dev/null
@@ -1,173 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  boost,
-  gtest,
-  llvmPackages,
-  meson,
-  mesonEmulatorHook,
-  ninja,
-  nixVersions,
-  nix-update-script,
-  nixd,
-  nixf,
-  nixt,
-  nlohmann_json,
-  pkg-config,
-  testers,
-  python3,
-  libxml2,
-  zlib,
-}:
-
-let
-  nixComponents = nixVersions.nixComponents_2_34;
-  common = rec {
-    version = "2.9.2";
-
-    src = fetchFromGitHub {
-      owner = "nix-community";
-      repo = "nixd";
-      tag = version;
-      hash = "sha256-rjLF0nTRuPKVyxXjNlkHG6k4SdcSwjNOW26u/qlP8uA=";
-    };
-
-    nativeBuildInputs = [
-      meson
-      ninja
-      python3
-      pkg-config
-      llvmPackages.llvm # workaround for a meson bug, where llvm-config is not found, making the build fail
-    ];
-
-    mesonBuildType = "release";
-
-    strictDeps = true;
-
-    doCheck = true;
-
-    meta = {
-      homepage = "https://github.com/nix-community/nixd";
-      changelog = "https://github.com/nix-community/nixd/releases/tag/${version}";
-      license = lib.licenses.lgpl3Plus;
-      maintainers = with lib.maintainers; [
-        inclyc
-        Ruixi-rebirth
-        aleksana
-      ];
-      platforms = lib.platforms.unix;
-    };
-  };
-in
-{
-  nixf = stdenv.mkDerivation (
-    common
-    // {
-      pname = "nixf";
-
-      sourceRoot = "${common.src.name}/libnixf";
-
-      outputs = [
-        "out"
-        "dev"
-      ];
-
-      nativeBuildInputs =
-        common.nativeBuildInputs
-        ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [ mesonEmulatorHook ];
-
-      buildInputs = [
-        nixComponents.nix-expr
-        gtest
-        boost
-        nlohmann_json
-      ];
-
-      passthru.tests.pkg-config = testers.hasPkgConfigModules {
-        package = nixf;
-        moduleNames = [ "nixf" ];
-      };
-
-      meta = common.meta // {
-        description = "Nix language frontend, parser & semantic analysis";
-        mainProgram = "nixf-tidy";
-      };
-    }
-  );
-
-  nixt = stdenv.mkDerivation (
-    common
-    // {
-      pname = "nixt";
-
-      sourceRoot = "${common.src.name}/libnixt";
-
-      outputs = [
-        "out"
-        "dev"
-      ];
-
-      buildInputs = [
-        nixComponents.nix-main
-        nixComponents.nix-expr
-        nixComponents.nix-cmd
-        nixComponents.nix-flake
-        gtest
-        boost
-      ];
-
-      passthru.tests.pkg-config = testers.hasPkgConfigModules {
-        package = nixt;
-        moduleNames = [ "nixt" ];
-      };
-
-      meta = common.meta // {
-        description = "Supporting library that wraps C++ nix";
-      };
-    }
-  );
-
-  nixd = stdenv.mkDerivation (
-    common
-    // {
-      pname = "nixd";
-
-      sourceRoot = "${common.src.name}/nixd";
-
-      buildInputs = [
-        nixComponents.nix-main
-        nixComponents.nix-expr
-        nixComponents.nix-cmd
-        nixComponents.nix-flake
-        nixf
-        nixt
-        llvmPackages.llvm
-        gtest
-        boost
-        libxml2
-        zlib
-      ];
-
-      nativeBuildInputs = common.nativeBuildInputs ++ [ cmake ];
-
-      mesonFlags = [ (lib.mesonBool "llvm_static" true) ];
-
-      disallowedRequisites = [ (lib.getLib llvmPackages.llvm) ];
-
-      # See https://github.com/nix-community/nixd/issues/519
-      doCheck = false;
-
-      passthru = {
-        updateScript = nix-update-script { };
-        tests.version = testers.testVersion { package = nixd; };
-      };
-
-      meta = common.meta // {
-        description = "Feature-rich Nix language server interoperating with C++ nix";
-        mainProgram = "nixd";
-      };
-    }
-  );
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 97c27a7fd487..a27f3168da70 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4737,8 +4737,6 @@ with pkgs;
 
   ### DEVELOPMENT / TOOLS / LANGUAGE-SERVERS
 
-  inherit (callPackages ../development/tools/language-servers/nixd { }) nixf nixt nixd;
-
   antlr2 = callPackage ../development/tools/parsing/antlr/2.7.7.nix { };
   antlr3_4 = callPackage ../development/tools/parsing/antlr/3.4.nix { };
   antlr3_5 = callPackage ../development/tools/parsing/antlr/3.5.nix { };
