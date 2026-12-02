From: "Aaron Davis" <aaron.m.davis@comcast.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tzdb_to_nx: init at 230326
Date: Wed, 02 Dec 2026 05:53:06 +0000
Message-ID: <596440.patch.18446917204a@nixpkgs.nixlore.dev>
In-Reply-To: <596440@nixpkgs.nixlore.dev>
References: <596440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596440/commits/18446917204a022b1be117e1ff7e18b7af403e51
X-GitHub-Login: amdlift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/eden/nx_tzdb.nix       | 54 -----------------------
 pkgs/by-name/ed/eden/package.nix       | 25 +++++------
 pkgs/by-name/tz/tzdb_to_nx/package.nix | 60 ++++++++++++++++++++++++++
 3 files changed, 71 insertions(+), 68 deletions(-)
 delete mode 100644 pkgs/by-name/ed/eden/nx_tzdb.nix
 create mode 100644 pkgs/by-name/tz/tzdb_to_nx/package.nix

diff --git a/pkgs/by-name/ed/eden/nx_tzdb.nix b/pkgs/by-name/ed/eden/nx_tzdb.nix
deleted file mode 100644
index db1c6f8ad4fb..000000000000
--- a/pkgs/by-name/ed/eden/nx_tzdb.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitea,
-  cmake,
-  ninja,
-  tzdata,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "tzdb_to_nx";
-  version = "230326";
-
-  src = fetchFromGitea {
-    domain = "git.eden-emu.dev";
-    owner = "eden-emu";
-    repo = "tzdb_to_nx";
-    tag = finalAttrs.version;
-    hash = "sha256-koz7C63oHVfrhrf9lfdUqw6idJWi21XRKQnb5PdoEb4=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-  ];
-
-  cmakeFlags = [
-    (lib.cmakeFeature "TZDB2NX_ZONEINFO_DIR" "${tzdata}/share/zoneinfo")
-    (lib.cmakeFeature "TZDB2NX_VERSION" tzdata.version)
-  ];
-
-  ninjaFlags = [ "x80e" ];
-
-  installPhase = ''
-    runHook preInstall
-
-    cp -r src/tzdb/nx $out
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "RFC 8536 time zone data converted to the Nintendo Switch format";
-    homepage = "https://git.crueter.xyz/misc/tzdb_to_nx";
-    maintainers = with lib.maintainers; [ marcin-serwin ];
-    license = with lib.licenses; [
-      # Converter
-      mit
-
-      # Data
-      publicDomain
-    ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/by-name/ed/eden/package.nix b/pkgs/by-name/ed/eden/package.nix
index 5234523b00ad..43ac4897683d 100644
--- a/pkgs/by-name/ed/eden/package.nix
+++ b/pkgs/by-name/ed/eden/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  nix-update-script,
   cmake,
   ninja,
   SDL2,
@@ -35,6 +36,7 @@
   sirit,
   spirv-headers,
   stb,
+  tzdb_to_nx,
   unordered_dense,
   vulkan-headers,
   vulkan-loader,
@@ -55,8 +57,6 @@ let
     hash = "sha256-OC22KdawYK9yKiffqc1rtgrBanVExYMi9jqhvkwMD6w=";
   };
 
-  nx_tzdb = callPackage ./nx_tzdb.nix { };
-
   # eden broken by latest httplib version bump
   # upstream likely not interested in fixes, actively looking to remove the dependency (https://git.eden-emu.dev/eden-emu/eden/issues/4194)
   # pin httplib for now, hopefully can entirely drop in next eden release
@@ -134,6 +134,7 @@ stdenv.mkDerivation (finalAttrs: {
     stb
     simpleini
     spirv-headers
+    tzdb_to_nx
     vulkan-headers
     vulkan-memory-allocator
     vulkan-utility-libraries
@@ -162,7 +163,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # use system libraries
     (lib.cmakeBool "CPMUTIL_FORCE_SYSTEM" true)
-    (lib.cmakeFeature "YUZU_TZDB_PATH" "${nx_tzdb}")
+    (lib.cmakeFeature "YUZU_TZDB_PATH" "${tzdb_to_nx}")
 
     # enable some optional features
     (lib.cmakeBool "YUZU_USE_QT_WEB_ENGINE" true)
@@ -195,18 +196,14 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    inherit nx_tzdb compat-list;
-
-    updateScript = writeScript "update-eden" ''
-      #!/usr/bin/env nix-shell
-      #!nix-shell -i bash -p nix-update
+    inherit tzdb_to_nx compat-list;
 
-      set -eu -o pipefail
-
-      # upstream has stray tags like test-tag2
-      nix-update eden --version-regex '^v([0-9.]+)$'
-      nix-update eden.nx_tzdb
-    '';
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "^v([0-9.]+)$"
+      ];
+    };
   };
 
   meta = {
diff --git a/pkgs/by-name/tz/tzdb_to_nx/package.nix b/pkgs/by-name/tz/tzdb_to_nx/package.nix
new file mode 100644
index 000000000000..9fd830996fbf
--- /dev/null
+++ b/pkgs/by-name/tz/tzdb_to_nx/package.nix
@@ -0,0 +1,60 @@
+{
+  stdenv,
+  nix-update-script,
+  lib,
+  fetchFromGitea,
+  cmake,
+  ninja,
+  tzdata,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tzdb_to_nx";
+  version = "230326";
+
+  src = fetchFromGitea {
+    domain = "git.eden-emu.dev";
+    owner = "eden-emu";
+    repo = "tzdb_to_nx";
+    tag = finalAttrs.version;
+    hash = "sha256-koz7C63oHVfrhrf9lfdUqw6idJWi21XRKQnb5PdoEb4=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "TZDB2NX_ZONEINFO_DIR" "${tzdata}/share/zoneinfo")
+    (lib.cmakeFeature "TZDB2NX_VERSION" tzdata.version)
+  ];
+
+  ninjaFlags = [ "x80e" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r src/tzdb/nx $out
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "RFC 8536 time zone data converted to the Nintendo Switch format";
+    homepage = "https://git.crueter.xyz/misc/tzdb_to_nx";
+    maintainers = with lib.maintainers; [ marcin-serwin ];
+    license = with lib.licenses; [
+      # Converter
+      mit
+
+      # Data
+      publicDomain
+    ];
+    platforms = lib.platforms.all;
+  };
+})
