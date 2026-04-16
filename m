From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] limesuite: migrate to by-name
Date: Thu, 16 Apr 2026 14:05:19 +0000
Message-ID: <510598.patch.7409a900400e@nixpkgs.nixlore.dev>
In-Reply-To: <510598@nixpkgs.nixlore.dev>
References: <510598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510598/commits/7409a900400e7178aae120fe4ccadcbf37119e31
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/limesuite/default.nix | 78 -------------------
 pkgs/by-name/li/limesuite/package.nix         | 78 +++++++++++++++++++
 pkgs/by-name/li/limesuiteWithGui/package.nix  |  7 ++
 pkgs/top-level/all-packages.nix               | 12 ---
 4 files changed, 85 insertions(+), 90 deletions(-)
 delete mode 100644 pkgs/applications/radio/limesuite/default.nix
 create mode 100644 pkgs/by-name/li/limesuite/package.nix
 create mode 100644 pkgs/by-name/li/limesuiteWithGui/package.nix

diff --git a/pkgs/applications/radio/limesuite/default.nix b/pkgs/applications/radio/limesuite/default.nix
deleted file mode 100644
index c36c9c9e371a..000000000000
--- a/pkgs/applications/radio/limesuite/default.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  sqlite,
-  wxwidgets_3_2,
-  libusb1,
-  soapysdr,
-  mesa_glu,
-  libx11,
-  gnuplot,
-  fltk,
-  withGui ? false,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "limesuite";
-  version = "23.11.0";
-
-  src = fetchFromGitHub {
-    owner = "myriadrf";
-    repo = "LimeSuite";
-    rev = "v${version}";
-    sha256 = "sha256-f1cXrkVCIc1MqTvlCUBFqzHLhIVueybVxipNZRlF2gE=";
-  };
-
-  patches = [
-    # CMake < 3.5 fix. Remove upon next version bump
-    (fetchpatch {
-      url = "https://github.com/myriadrf/LimeSuite/commit/4e5ad459d50c922267a008e5cecb3efdbff31f09.patch";
-      hash = "sha256-OASki3bISJvV7wjMz0pBT3kO5RvJ5BnymiF6ruHkCJ8=";
-    })
-    # Fixes for C23 (GCC 15). Remove upon next version bump
-    (fetchpatch {
-      url = "https://github.com/myriadrf/LimeSuite/commit/524cd2e548b11084e6f739b2dfe0f958c2e30354.patch";
-      hash = "sha256-wxwhFjXcIgBMTJoJ6efdtyttxMFZviCTXtEb2qFX9yU=";
-    })
-  ];
-
-  nativeBuildInputs = [ cmake ];
-
-  cmakeFlags = [
-    "-DOpenGL_GL_PREFERENCE=GLVND"
-  ]
-  ++ lib.optional (!withGui) "-DENABLE_GUI=OFF";
-
-  buildInputs = [
-    libusb1
-    sqlite
-    gnuplot
-    libusb1
-    soapysdr
-  ]
-  ++ lib.optionals withGui [
-    fltk
-    libx11
-    mesa_glu
-    wxwidgets_3_2
-  ];
-
-  doInstallCheck = true;
-
-  postInstall = ''
-    install -Dm444 -t $out/lib/udev/rules.d ../udev-rules/64-limesuite.rules
-    install -Dm444 -t $out/share/limesuite bin/Release/lms7suite_mcu/*
-  '';
-
-  meta = {
-    description = "Driver and GUI for LMS7002M-based SDR platforms";
-    homepage = "https://github.com/myriadrf/LimeSuite";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ markuskowa ];
-    platforms = lib.platforms.unix;
-    badPlatforms = lib.optionals withGui lib.platforms.darwin; # withGui transitively depends on mesa, which is broken on darwin
-  };
-}
diff --git a/pkgs/by-name/li/limesuite/package.nix b/pkgs/by-name/li/limesuite/package.nix
new file mode 100644
index 000000000000..c36c9c9e371a
--- /dev/null
+++ b/pkgs/by-name/li/limesuite/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  sqlite,
+  wxwidgets_3_2,
+  libusb1,
+  soapysdr,
+  mesa_glu,
+  libx11,
+  gnuplot,
+  fltk,
+  withGui ? false,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "limesuite";
+  version = "23.11.0";
+
+  src = fetchFromGitHub {
+    owner = "myriadrf";
+    repo = "LimeSuite";
+    rev = "v${version}";
+    sha256 = "sha256-f1cXrkVCIc1MqTvlCUBFqzHLhIVueybVxipNZRlF2gE=";
+  };
+
+  patches = [
+    # CMake < 3.5 fix. Remove upon next version bump
+    (fetchpatch {
+      url = "https://github.com/myriadrf/LimeSuite/commit/4e5ad459d50c922267a008e5cecb3efdbff31f09.patch";
+      hash = "sha256-OASki3bISJvV7wjMz0pBT3kO5RvJ5BnymiF6ruHkCJ8=";
+    })
+    # Fixes for C23 (GCC 15). Remove upon next version bump
+    (fetchpatch {
+      url = "https://github.com/myriadrf/LimeSuite/commit/524cd2e548b11084e6f739b2dfe0f958c2e30354.patch";
+      hash = "sha256-wxwhFjXcIgBMTJoJ6efdtyttxMFZviCTXtEb2qFX9yU=";
+    })
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [
+    "-DOpenGL_GL_PREFERENCE=GLVND"
+  ]
+  ++ lib.optional (!withGui) "-DENABLE_GUI=OFF";
+
+  buildInputs = [
+    libusb1
+    sqlite
+    gnuplot
+    libusb1
+    soapysdr
+  ]
+  ++ lib.optionals withGui [
+    fltk
+    libx11
+    mesa_glu
+    wxwidgets_3_2
+  ];
+
+  doInstallCheck = true;
+
+  postInstall = ''
+    install -Dm444 -t $out/lib/udev/rules.d ../udev-rules/64-limesuite.rules
+    install -Dm444 -t $out/share/limesuite bin/Release/lms7suite_mcu/*
+  '';
+
+  meta = {
+    description = "Driver and GUI for LMS7002M-based SDR platforms";
+    homepage = "https://github.com/myriadrf/LimeSuite";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ markuskowa ];
+    platforms = lib.platforms.unix;
+    badPlatforms = lib.optionals withGui lib.platforms.darwin; # withGui transitively depends on mesa, which is broken on darwin
+  };
+}
diff --git a/pkgs/by-name/li/limesuiteWithGui/package.nix b/pkgs/by-name/li/limesuiteWithGui/package.nix
new file mode 100644
index 000000000000..3c6de9daaaad
--- /dev/null
+++ b/pkgs/by-name/li/limesuiteWithGui/package.nix
@@ -0,0 +1,7 @@
+{
+  limesuite,
+}:
+
+limesuite.override {
+  withGui = true;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dbd14bed93e4..61809863fdeb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2865,18 +2865,6 @@ with pkgs;
 
   licensee = callPackage ../tools/package-management/licensee { };
 
-  inherit
-    ({
-      limesuite = callPackage ../applications/radio/limesuite {
-      };
-      limesuiteWithGui = limesuite.override {
-        withGui = true;
-      };
-    })
-    limesuite
-    limesuiteWithGui
-    ;
-
   linux-gpib = callPackage ../applications/science/electronics/linux-gpib/user.nix { };
 
   liquidctl = with python3Packages; toPythonApplication liquidctl;
