From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/24] openav-artyfx: rename from artyFX
Date: Sun, 08 Feb 2026 11:06:25 +0000
Message-ID: <488280.patch.52d1bba3490e@nixpkgs.nixlore.dev>
In-Reply-To: <488280@nixpkgs.nixlore.dev>
References: <488280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488280/commits/52d1bba3490e4f68105bdaa4c07cf86fa69e8944
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream repo name is openAV-artyFX,
so the package name is the lowercase of that.
---
 pkgs/by-name/ar/artyFX/package.nix        | 61 -----------------------
 pkgs/by-name/op/openav-artyfx/package.nix | 61 +++++++++++++++++++++++
 pkgs/top-level/aliases.nix                |  1 +
 3 files changed, 62 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/by-name/ar/artyFX/package.nix
 create mode 100644 pkgs/by-name/op/openav-artyfx/package.nix

diff --git a/pkgs/by-name/ar/artyFX/package.nix b/pkgs/by-name/ar/artyFX/package.nix
deleted file mode 100644
index 650b83b4dda1..000000000000
--- a/pkgs/by-name/ar/artyFX/package.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cairomm,
-  cmake,
-  libjack2,
-  libpthread-stubs,
-  libxdmcp,
-  libxshmfence,
-  libsndfile,
-  lv2,
-  ntk,
-  pkg-config,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "artyFX";
-  version = "1.3.1";
-
-  src = fetchFromGitHub {
-    owner = "openAVproductions";
-    repo = "openAV-ArtyFX";
-    rev = "release-${finalAttrs.version}";
-    hash = "sha256-GD9nwXdXSJX5OvAMxEAnngkvRW+E1jrNfWXK122bsTM=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-  buildInputs = [
-    cairomm
-    libjack2
-    libpthread-stubs
-    libxdmcp
-    libxshmfence
-    libsndfile
-    lv2
-    ntk
-  ];
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt --replace-fail \
-      'cmake_minimum_required (VERSION 2.6)' \
-      'cmake_minimum_required(VERSION 4.0)'
-    substituteInPlace src/avtk/CMakeLists.txt --replace-fail \
-      'cmake_minimum_required (VERSION 2.6)' \
-      'cmake_minimum_required(VERSION 4.0)'
-  '';
-
-  meta = {
-    homepage = "http://openavproductions.com/artyfx/";
-    description = "LV2 plugin bundle of artistic realtime effects";
-    license = lib.licenses.gpl2;
-    maintainers = [ lib.maintainers.magnetophon ];
-    platforms = lib.platforms.linux;
-    # Build uses `-msse` and `-mfpmath=sse`
-    badPlatforms = [ "aarch64-linux" ];
-  };
-})
diff --git a/pkgs/by-name/op/openav-artyfx/package.nix b/pkgs/by-name/op/openav-artyfx/package.nix
new file mode 100644
index 000000000000..cc615bb1fb98
--- /dev/null
+++ b/pkgs/by-name/op/openav-artyfx/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cairomm,
+  cmake,
+  libjack2,
+  libpthread-stubs,
+  libxdmcp,
+  libxshmfence,
+  libsndfile,
+  lv2,
+  ntk,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "openav-artyfx";
+  version = "1.3.1";
+
+  src = fetchFromGitHub {
+    owner = "openAVproductions";
+    repo = "openAV-ArtyFX";
+    rev = "release-${finalAttrs.version}";
+    hash = "sha256-GD9nwXdXSJX5OvAMxEAnngkvRW+E1jrNfWXK122bsTM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  buildInputs = [
+    cairomm
+    libjack2
+    libpthread-stubs
+    libxdmcp
+    libxshmfence
+    libsndfile
+    lv2
+    ntk
+  ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      'cmake_minimum_required (VERSION 2.6)' \
+      'cmake_minimum_required(VERSION 4.0)'
+    substituteInPlace src/avtk/CMakeLists.txt --replace-fail \
+      'cmake_minimum_required (VERSION 2.6)' \
+      'cmake_minimum_required(VERSION 4.0)'
+  '';
+
+  meta = {
+    homepage = "http://openavproductions.com/artyfx/";
+    description = "LV2 plugin bundle of artistic realtime effects";
+    license = lib.licenses.gpl2;
+    maintainers = [ lib.maintainers.magnetophon ];
+    platforms = lib.platforms.linux;
+    # Build uses `-msse` and `-mfpmath=sse`
+    badPlatforms = [ "aarch64-linux" ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ba5899e772b8..893174a1741b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -325,6 +325,7 @@ mapAliases {
   arrayfire = throw "arrayfire was removed due to numerous vulnerabilities in freeimage"; # Added 2025-10-23
   artichoke = throw "artichoke has been removed due to being archived upstream."; # Added 2025-11-04
   artim-dark = aritim-dark; # Added 2025-07-27
+  artyFX = openav-artyfx; # Added 2026-02-08
   aseprite-unfree = throw "'aseprite-unfree' has been renamed to/replaced by 'aseprite'"; # Converted to throw 2025-10-27
   asio_1_10 = throw "'asio_1_10' has been removed as it is outdated and unused. Use 'asio' instead"; # Added 2025-12-03
   asitop = throw "'asitop' has been renamed to/replaced by 'macpm'"; # Converted to throw 2025-10-27
