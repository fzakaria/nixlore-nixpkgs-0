From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/29] qpwgraph: modernize, move to by-name/
Date: Sat, 18 Oct 2025 15:24:48 +0000
Message-ID: <453254.patch.69538d72e51f@nixpkgs.nixlore.dev>
In-Reply-To: <453254@nixpkgs.nixlore.dev>
References: <453254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453254/commits/69538d72e51f1f17bb95b3227bb2d27548dcb96b
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/qpwgraph/default.nix | 60 --------------------
 pkgs/by-name/qp/qpwgraph/package.nix         | 57 +++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 57 insertions(+), 62 deletions(-)
 delete mode 100644 pkgs/applications/audio/qpwgraph/default.nix
 create mode 100644 pkgs/by-name/qp/qpwgraph/package.nix

diff --git a/pkgs/applications/audio/qpwgraph/default.nix b/pkgs/applications/audio/qpwgraph/default.nix
deleted file mode 100644
index 361db3c008ad..000000000000
--- a/pkgs/applications/audio/qpwgraph/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  cmake,
-  pkg-config,
-  wrapQtAppsHook,
-  qtbase,
-  qtsvg,
-  qtwayland,
-  alsa-lib,
-  pipewire,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "qpwgraph";
-  version = "0.9.6";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.freedesktop.org";
-    owner = "rncbc";
-    repo = "qpwgraph";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-zhp6Mkb8iQF8tGXkYu+lgbMUNN/fk/gWBhzeDS4myJ0=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-    qtsvg
-    qtwayland
-    alsa-lib
-    pipewire
-  ];
-
-  cmakeFlags = [ "-DCONFIG_WAYLAND=ON" ];
-
-  meta = with lib; {
-    description = "Qt graph manager for PipeWire, similar to QjackCtl";
-    longDescription = ''
-      qpwgraph is a graph manager dedicated for PipeWire,
-      using the Qt C++ framework, based and pretty much like
-      the same of QjackCtl.
-    '';
-    homepage = "https://gitlab.freedesktop.org/rncbc/qpwgraph";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
-      kanashimia
-      exi
-      Scrumplex
-    ];
-    mainProgram = "qpwgraph";
-  };
-})
diff --git a/pkgs/by-name/qp/qpwgraph/package.nix b/pkgs/by-name/qp/qpwgraph/package.nix
new file mode 100644
index 000000000000..9bb5f30d00ff
--- /dev/null
+++ b/pkgs/by-name/qp/qpwgraph/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+  pkg-config,
+  alsa-lib,
+  pipewire,
+  kdePackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qpwgraph";
+  version = "0.9.6";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "rncbc";
+    repo = "qpwgraph";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-zhp6Mkb8iQF8tGXkYu+lgbMUNN/fk/gWBhzeDS4myJ0=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    kdePackages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    kdePackages.qtbase
+    kdePackages.qtsvg
+    kdePackages.qtwayland
+    alsa-lib
+    pipewire
+  ];
+
+  cmakeFlags = [ "-DCONFIG_WAYLAND=ON" ];
+
+  meta = {
+    description = "Qt graph manager for PipeWire, similar to QjackCtl";
+    longDescription = ''
+      qpwgraph is a graph manager dedicated for PipeWire,
+      using the Qt C++ framework, based and pretty much like
+      the same of QjackCtl.
+    '';
+    homepage = "https://gitlab.freedesktop.org/rncbc/qpwgraph";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      kanashimia
+      exi
+      Scrumplex
+    ];
+    mainProgram = "qpwgraph";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 99ac71eaeac3..7ede4d86314a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12255,8 +12255,6 @@ with pkgs;
 
   qnotero = libsForQt5.callPackage ../applications/office/qnotero { };
 
-  qpwgraph = qt6Packages.callPackage ../applications/audio/qpwgraph { };
-
   qsampler = libsForQt5.callPackage ../applications/audio/qsampler { };
 
   qsstv = qt5.callPackage ../applications/radio/qsstv { };
