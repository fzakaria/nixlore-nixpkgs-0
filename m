From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/31] kompute: move to by-name
Date: Thu, 21 Aug 2025 08:34:21 +0000
Message-ID: <435514.patch.e917bd15d29f@nixpkgs.nixlore.dev>
In-Reply-To: <435514@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514/commits/e917bd15d29fd544b33f8698b7ffbba53ea22a0e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kompute/package.nix           | 76 +++++++++++++++++++
 .../development/libraries/kompute/default.nix | 76 -------------------
 pkgs/top-level/all-packages.nix               |  4 -
 3 files changed, 76 insertions(+), 80 deletions(-)
 create mode 100644 pkgs/by-name/ko/kompute/package.nix
 delete mode 100644 pkgs/development/libraries/kompute/default.nix

diff --git a/pkgs/by-name/ko/kompute/package.nix b/pkgs/by-name/ko/kompute/package.nix
new file mode 100644
index 000000000000..a0598a632626
--- /dev/null
+++ b/pkgs/by-name/ko/kompute/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  vulkan-headers,
+  vulkan-loader,
+  fmt_10,
+  spdlog,
+  glslang,
+  ninja,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "kompute";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "KomputeProject";
+    repo = "kompute";
+    rev = "v${version}";
+    hash = "sha256-cf9Ef85R+VKao286+WHLgBWUqgwvuRocgeCzVJOGbdc=";
+  };
+
+  cmakeFlags = [
+    "-DKOMPUTE_OPT_USE_SPDLOG=ON"
+    # Doesn’t work without the vendored `spdlog`, and is redundant.
+    "-DKOMPUTE_OPT_LOG_LEVEL_DISABLED=ON"
+    "-DKOMPUTE_OPT_USE_BUILT_IN_SPDLOG=OFF"
+    "-DKOMPUTE_OPT_USE_BUILT_IN_FMT=OFF"
+    "-DKOMPUTE_OPT_USE_BUILT_IN_GOOGLE_TEST=OFF"
+    "-DKOMPUTE_OPT_USE_BUILT_IN_PYBIND11=OFF"
+    "-DKOMPUTE_OPT_USE_BUILT_IN_VULKAN_HEADER=OFF"
+    "-DKOMPUTE_OPT_DISABLE_VULKAN_VERSION_CHECK=ON"
+    "-DKOMPUTE_OPT_INSTALL=1"
+  ];
+
+  patches = [
+    # FIXME: remove next update
+    (fetchpatch {
+      name = "vulkan-14-support.patch";
+      url = "https://github.com/KomputeProject/kompute/commit/299b11fb4b8a7607c5d2c27e2735f26b06ae8e29.patch";
+      sha256 = "sha256-JuoTQ+VjIdyF+I1IcT1ofbBjRS0Ibm2w6F2jrRJlx40=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+  buildInputs = [
+    fmt_10
+    spdlog
+  ];
+  propagatedBuildInputs = [
+    glslang
+    vulkan-headers
+    vulkan-loader
+  ];
+
+  meta = with lib; {
+    description = "General purpose GPU compute framework built on Vulkan";
+    longDescription = ''
+      General purpose GPU compute framework built on Vulkan to
+      support 1000s of cross vendor graphics cards (AMD,
+      Qualcomm, NVIDIA & friends). Blazing fast, mobile-enabled,
+      asynchronous and optimized for advanced GPU data
+      processing usecases. Backed by the Linux Foundation"
+    '';
+    homepage = "https://kompute.cc/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ atila ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/kompute/default.nix b/pkgs/development/libraries/kompute/default.nix
deleted file mode 100644
index 61da508306c6..000000000000
--- a/pkgs/development/libraries/kompute/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  vulkan-headers,
-  vulkan-loader,
-  fmt,
-  spdlog,
-  glslang,
-  ninja,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "kompute";
-  version = "0.9.0";
-
-  src = fetchFromGitHub {
-    owner = "KomputeProject";
-    repo = "kompute";
-    rev = "v${version}";
-    hash = "sha256-cf9Ef85R+VKao286+WHLgBWUqgwvuRocgeCzVJOGbdc=";
-  };
-
-  cmakeFlags = [
-    "-DKOMPUTE_OPT_USE_SPDLOG=ON"
-    # Doesn’t work without the vendored `spdlog`, and is redundant.
-    "-DKOMPUTE_OPT_LOG_LEVEL_DISABLED=ON"
-    "-DKOMPUTE_OPT_USE_BUILT_IN_SPDLOG=OFF"
-    "-DKOMPUTE_OPT_USE_BUILT_IN_FMT=OFF"
-    "-DKOMPUTE_OPT_USE_BUILT_IN_GOOGLE_TEST=OFF"
-    "-DKOMPUTE_OPT_USE_BUILT_IN_PYBIND11=OFF"
-    "-DKOMPUTE_OPT_USE_BUILT_IN_VULKAN_HEADER=OFF"
-    "-DKOMPUTE_OPT_DISABLE_VULKAN_VERSION_CHECK=ON"
-    "-DKOMPUTE_OPT_INSTALL=1"
-  ];
-
-  patches = [
-    # FIXME: remove next update
-    (fetchpatch {
-      name = "vulkan-14-support.patch";
-      url = "https://github.com/KomputeProject/kompute/commit/299b11fb4b8a7607c5d2c27e2735f26b06ae8e29.patch";
-      sha256 = "sha256-JuoTQ+VjIdyF+I1IcT1ofbBjRS0Ibm2w6F2jrRJlx40=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-  ];
-  buildInputs = [
-    fmt
-    spdlog
-  ];
-  propagatedBuildInputs = [
-    glslang
-    vulkan-headers
-    vulkan-loader
-  ];
-
-  meta = with lib; {
-    description = "General purpose GPU compute framework built on Vulkan";
-    longDescription = ''
-      General purpose GPU compute framework built on Vulkan to
-      support 1000s of cross vendor graphics cards (AMD,
-      Qualcomm, NVIDIA & friends). Blazing fast, mobile-enabled,
-      asynchronous and optimized for advanced GPU data
-      processing usecases. Backed by the Linux Foundation"
-    '';
-    homepage = "https://kompute.cc/";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ atila ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6a8a6d24204b..f1fdc283adb9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15410,10 +15410,6 @@ with pkgs;
 
   kmonad = haskellPackages.kmonad.bin;
 
-  kompute = callPackage ../development/libraries/kompute {
-    fmt = fmt_10;
-  };
-
   # In general we only want keep the last three minor versions around that
   # correspond to the last three supported kubernetes versions:
   # https://kubernetes.io/docs/setup/release/version-skew-policy/#supported-versions
