From: "aoli-al" <aoli.al@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ipu7-camera-hal: init at 20260629_1
Date: Wed, 15 Jul 2026 05:37:20 +0000
Message-ID: <542085.patch.06fd127f0293@nixpkgs.nixlore.dev>
In-Reply-To: <542085@nixpkgs.nixlore.dev>
References: <542085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542085/commits/06fd127f0293547d17fbe6fd3a211f15cf8a2781
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Ao Li <aoli.al@hotmail.com>
Co-Authored-By: Atlas Yu <pseudoc@163.com>
---
 pkgs/by-name/ip/ipu7x-camera-hal/package.nix | 109 +++++++++++++++++++
 pkgs/top-level/all-packages.nix              |   4 +
 2 files changed, 113 insertions(+)
 create mode 100644 pkgs/by-name/ip/ipu7x-camera-hal/package.nix

diff --git a/pkgs/by-name/ip/ipu7x-camera-hal/package.nix b/pkgs/by-name/ip/ipu7x-camera-hal/package.nix
new file mode 100644
index 000000000000..b17ca4492245
--- /dev/null
+++ b/pkgs/by-name/ip/ipu7x-camera-hal/package.nix
@@ -0,0 +1,109 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  # build
+  cmake,
+  pkg-config,
+
+  # runtime
+  expat,
+  ipu7-camera-bins,
+  jsoncpp,
+  libtool,
+  gst_all_1,
+  libdrm,
+
+  # Pick one of
+  # - ipu7x (Lunar Lake)
+  # - ipu75xa (Lunar Lake)
+  ipuVersion ? "ipu7x",
+}:
+let
+  ipuTarget =
+    {
+      "ipu7x" = "ipu_lnl";
+      "ipu75xa" = "ipu_lnl";
+    }
+    .${ipuVersion};
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "${ipuVersion}-camera-hal";
+  version = "20260629_1";
+
+  src = fetchFromGitHub {
+    owner = "intel";
+    repo = "ipu7-camera-hal";
+    rev = finalAttrs.version;
+    hash = "sha256-uiVPQBMHUBP9ZFzX0QMimIpgbmvm7JLTkD588V07iGw=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+    "-DBUILD_CAMHAL_ADAPTOR=ON"
+    "-DBUILD_CAMHAL_PLUGIN=ON"
+    "-DIPU_VERSIONS=${ipuVersion}"
+    "-DUSE_STATIC_GRAPH=ON"
+    "-DUSE_STATIC_GRAPH_AUTOGEN=ON"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-error";
+
+  enableParallelBuilding = true;
+
+  buildInputs = [
+    expat
+    ipu7-camera-bins
+    jsoncpp
+    libtool
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    libdrm
+  ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'set (CMAKE_CXX_STANDARD 11)' \
+                     'set (CMAKE_CXX_STANDARD 17)'
+    substituteInPlace src/platformdata/JsonParserBase.h \
+      --replace-fail '<jsoncpp/json/json.h>' '<json/json.h>'
+  '';
+
+  postInstall = ''
+    mkdir -p $out/include/${ipuTarget}/
+    cp -r $src/include $out/include/${ipuTarget}/libcamhal
+  '';
+
+  postFixup = ''
+    for lib in $out/lib/*.so; do
+      patchelf --add-rpath "${ipu7-camera-bins}/lib" $lib
+    done
+  '';
+
+  passthru = {
+    inherit ipuVersion ipuTarget;
+  };
+
+  meta = {
+    description = "HAL for processing of images in userspace";
+    homepage = "https://github.com/intel/ipu7-camera-hal";
+    license = lib.licenses.asl20;
+    maintainers = [
+      lib.maintainers.aoli-al
+      lib.maintainers.pseudocc
+    ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 22cfe067e556..e337a8d1cf1b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7689,6 +7689,10 @@ with pkgs;
     ipuVersion = "ipu6epmtl";
   };
 
+  ipu75xa-camera-hal = ipu7x-camera-hal.override {
+    ipuVersion = "ipu75xa";
+  };
+
   iputils = hiPrio (callPackage ../os-specific/linux/iputils { });
   # hiPrio for collisions with inetutils (ping)
 
