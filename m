From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zsnes2: migrate to by-name
Date: Mon, 28 Jul 2025 13:21:11 +0000
Message-ID: <429088.patch.287ccef6844b@nixpkgs.nixlore.dev>
In-Reply-To: <429088@nixpkgs.nixlore.dev>
References: <429088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429088/commits/287ccef6844b650f160a1653909a8f3de80d35c0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/zsnes/2.x.nix | 70 -----------------------
 pkgs/by-name/zs/zsnes2/package.nix        | 61 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 61 insertions(+), 72 deletions(-)
 delete mode 100644 pkgs/applications/emulators/zsnes/2.x.nix
 create mode 100644 pkgs/by-name/zs/zsnes2/package.nix

diff --git a/pkgs/applications/emulators/zsnes/2.x.nix b/pkgs/applications/emulators/zsnes/2.x.nix
deleted file mode 100644
index 5a313443fee7..000000000000
--- a/pkgs/applications/emulators/zsnes/2.x.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  SDL,
-  libGL,
-  libGLU,
-  libpng,
-  libx11,
-  nasm,
-  pkg-config,
-  zlib,
-  udevCheckHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "zsnes2";
-  version = "2.0.12";
-
-  src = fetchFromGitHub {
-    owner = "xyproto";
-    repo = "zsnes";
-    tag = finalAttrs.version;
-    hash = "sha256-Xz+9YgMpnHyno7vP67aut4tIyG/gTn7SnU2FO2QMND0=";
-  };
-
-  nativeBuildInputs = [
-    nasm
-    pkg-config
-    udevCheckHook
-  ];
-
-  buildInputs = [
-    SDL
-    libGL
-    libGLU
-    libpng
-    libx11
-    zlib
-  ];
-
-  dontConfigure = true;
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    # Until upstream fixes the issues...
-    "-Wp,-D_FORTIFY_SOURCE=0"
-  ];
-
-  installFlags = [
-    "PREFIX=${placeholder "out"}"
-  ];
-
-  postInstall = ''
-    install -Dm644 linux/zsnes.desktop $out/share/applications/zsnes.desktop
-    install -Dm644 icons/16x16x32.png $out/share/icons/hicolor/16x16/apps/zsnes.png
-    install -Dm644 icons/32x32x32.png $out/share/icons/hicolor/32x32/apps/zsnes.png
-    install -Dm644 icons/48x48x32.png $out/share/icons/hicolor/48x48/apps/zsnes.png
-    install -Dm644 icons/64x64x32.png $out/share/icons/hicolor/64x64/apps/zsnes.png
-  '';
-
-  doInstallCheck = true;
-
-  meta = {
-    homepage = "https://github.com/xyproto/zsnes";
-    description = "Maintained fork of zsnes";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
-    platforms = lib.intersectLists lib.platforms.linux lib.platforms.x86;
-  };
-})
diff --git a/pkgs/by-name/zs/zsnes2/package.nix b/pkgs/by-name/zs/zsnes2/package.nix
new file mode 100644
index 000000000000..3b679e94ceed
--- /dev/null
+++ b/pkgs/by-name/zs/zsnes2/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  fetchFromGitHub,
+  pkgsi686Linux,
+}:
+
+pkgsi686Linux.stdenv.mkDerivation (finalAttrs: {
+  pname = "zsnes2";
+  version = "2.0.12";
+
+  src = fetchFromGitHub {
+    owner = "xyproto";
+    repo = "zsnes";
+    tag = finalAttrs.version;
+    hash = "sha256-Xz+9YgMpnHyno7vP67aut4tIyG/gTn7SnU2FO2QMND0=";
+  };
+
+  nativeBuildInputs = [
+    pkgsi686Linux.nasm
+    pkgsi686Linux.pkg-config
+    pkgsi686Linux.udevCheckHook
+  ];
+
+  buildInputs = [
+    pkgsi686Linux.SDL
+    pkgsi686Linux.libGL
+    pkgsi686Linux.libGLU
+    pkgsi686Linux.libpng
+    pkgsi686Linux.libx11
+    pkgsi686Linux.zlib
+  ];
+
+  dontConfigure = true;
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    # Until upstream fixes the issues...
+    "-Wp,-D_FORTIFY_SOURCE=0"
+  ];
+
+  installFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  postInstall = ''
+    install -Dm644 linux/zsnes.desktop $out/share/applications/zsnes.desktop
+    install -Dm644 icons/16x16x32.png $out/share/icons/hicolor/16x16/apps/zsnes.png
+    install -Dm644 icons/32x32x32.png $out/share/icons/hicolor/32x32/apps/zsnes.png
+    install -Dm644 icons/48x48x32.png $out/share/icons/hicolor/48x48/apps/zsnes.png
+    install -Dm644 icons/64x64x32.png $out/share/icons/hicolor/64x64/apps/zsnes.png
+  '';
+
+  doInstallCheck = true;
+
+  meta = {
+    homepage = "https://github.com/xyproto/zsnes";
+    description = "Maintained fork of zsnes";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ ];
+    platforms = lib.intersectLists lib.platforms.linux lib.platforms.x86;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0467c1e73a3e..384ac53bc2cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1257,8 +1257,6 @@ with pkgs;
 
   winetricks = callPackage ../applications/emulators/wine/winetricks.nix { };
 
-  zsnes2 = pkgsi686Linux.callPackage ../applications/emulators/zsnes/2.x.nix { };
-
   ### APPLICATIONS/EMULATORS/RETROARCH
 
   libretro = recurseIntoAttrs (callPackage ../applications/emulators/libretro { });
