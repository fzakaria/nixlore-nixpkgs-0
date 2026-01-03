From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/23] kernelshark: move to by-name
Date: Sat, 03 Jan 2026 01:41:50 +0000
Message-ID: <476463.patch.b2e1a996ffd4@nixpkgs.nixlore.dev>
In-Reply-To: <476463@nixpkgs.nixlore.dev>
References: <476463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476463/commits/b2e1a996ffd48e7a6067f4c9ad33e5459659ce7c
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kernelshark/package.nix       | 69 ++++++++++++++++++
 .../linux/trace-cmd/kernelshark.nix           | 72 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 69 insertions(+), 74 deletions(-)
 create mode 100644 pkgs/by-name/ke/kernelshark/package.nix
 delete mode 100644 pkgs/os-specific/linux/trace-cmd/kernelshark.nix

diff --git a/pkgs/by-name/ke/kernelshark/package.nix b/pkgs/by-name/ke/kernelshark/package.nix
new file mode 100644
index 000000000000..a6a43e7fd72d
--- /dev/null
+++ b/pkgs/by-name/ke/kernelshark/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  qt6,
+  cmake,
+  json_c,
+  mesa_glu,
+  libglut,
+  trace-cmd,
+  pkg-config,
+  libtraceevent,
+  libtracefs,
+  freefont_ttf,
+  fetchpatch,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kernelshark";
+  version = "2.4.0";
+
+  src = fetchzip {
+    url = "https://git.kernel.org/pub/scm/utils/trace-cmd/kernel-shark.git/snapshot/kernelshark-v${finalAttrs.version}.tar.gz";
+    hash = "sha256-OT6ClyZRE+pxWwm+sfzvN3CnoCIyxcAiVsi1fdzaT4M=";
+  };
+
+  patches = [
+    # kernelshark: Allow building with CMake 4+
+    (fetchpatch {
+      url = "https://lore.kernel.org/linux-trace-devel/20251010131715.1123934-1-michal.sojka@cvut.cz/raw";
+      hash = "sha256-hT+EhauFlQGjhXyq7Z9FwjS3C+0Jlz6n5BDKCXwzBCc=";
+    })
+  ];
+
+  outputs = [ "out" ];
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtscxml
+    qt6.qtwayland
+    json_c
+    mesa_glu
+    libglut
+    libtraceevent
+    libtracefs
+    trace-cmd
+  ];
+
+  cmakeFlags = [
+    "-D_INSTALL_PREFIX=${placeholder "out"}"
+    "-D_POLKIT_INSTALL_PREFIX=${placeholder "out"}"
+    "-DPKG_CONGIG_DIR=${placeholder "out"}/lib/pkgconfig"
+    "-DTT_FONT_FILE=${freefont_ttf}/share/fonts/truetype/FreeSans.ttf"
+  ];
+
+  meta = {
+    description = "GUI for trace-cmd which is an interface for the Linux kernel ftrace subsystem";
+    homepage = "https://kernelshark.org/";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ basvandijk ];
+  };
+})
diff --git a/pkgs/os-specific/linux/trace-cmd/kernelshark.nix b/pkgs/os-specific/linux/trace-cmd/kernelshark.nix
deleted file mode 100644
index d7136f4a5d71..000000000000
--- a/pkgs/os-specific/linux/trace-cmd/kernelshark.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  qtbase,
-  qtscxml,
-  cmake,
-  json_c,
-  mesa_glu,
-  libglut,
-  trace-cmd,
-  pkg-config,
-  libtraceevent,
-  libtracefs,
-  freefont_ttf,
-  wrapQtAppsHook,
-  qtwayland,
-  fetchpatch,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "kernelshark";
-  version = "2.4.0";
-
-  src = fetchzip {
-    url = "https://git.kernel.org/pub/scm/utils/trace-cmd/kernel-shark.git/snapshot/kernelshark-v${finalAttrs.version}.tar.gz";
-    hash = "sha256-OT6ClyZRE+pxWwm+sfzvN3CnoCIyxcAiVsi1fdzaT4M=";
-  };
-
-  patches = [
-    # kernelshark: Allow building with CMake 4+
-    (fetchpatch {
-      url = "https://lore.kernel.org/linux-trace-devel/20251010131715.1123934-1-michal.sojka@cvut.cz/raw";
-      hash = "sha256-hT+EhauFlQGjhXyq7Z9FwjS3C+0Jlz6n5BDKCXwzBCc=";
-    })
-  ];
-
-  outputs = [ "out" ];
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-    qtscxml
-    qtwayland
-    json_c
-    mesa_glu
-    libglut
-    libtraceevent
-    libtracefs
-    trace-cmd
-  ];
-
-  cmakeFlags = [
-    "-D_INSTALL_PREFIX=${placeholder "out"}"
-    "-D_POLKIT_INSTALL_PREFIX=${placeholder "out"}"
-    "-DPKG_CONGIG_DIR=${placeholder "out"}/lib/pkgconfig"
-    "-DTT_FONT_FILE=${freefont_ttf}/share/fonts/truetype/FreeSans.ttf"
-  ];
-
-  meta = {
-    description = "GUI for trace-cmd which is an interface for the Linux kernel ftrace subsystem";
-    homepage = "https://kernelshark.org/";
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ basvandijk ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 554dc5d71d46..2502e8d9dffb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3686,8 +3686,6 @@ with pkgs;
 
   trace-cmd = callPackage ../os-specific/linux/trace-cmd { };
 
-  kernelshark = qt6Packages.callPackage ../os-specific/linux/trace-cmd/kernelshark.nix { };
-
   translatelocally-models = recurseIntoAttrs (callPackages ../misc/translatelocally-models { });
 
   translatepy = with python3.pkgs; toPythonApplication translatepy;
