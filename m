From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gwe: migrate to by-name, modernize derivation
Date: Tue, 03 Mar 2026 02:44:29 +0000
Message-ID: <496065.patch.ecc6632acedf@nixpkgs.nixlore.dev>
In-Reply-To: <496065@nixpkgs.nixlore.dev>
References: <496065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496065/commits/ecc6632acedf11a0c37dcc8837da20af522e1484
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gw/gwe/package.nix | 104 ++++++++++++++++++++++++++++++++
 pkgs/tools/misc/gwe/default.nix | 103 -------------------------------
 pkgs/top-level/all-packages.nix |   4 --
 3 files changed, 104 insertions(+), 107 deletions(-)
 create mode 100644 pkgs/by-name/gw/gwe/package.nix
 delete mode 100644 pkgs/tools/misc/gwe/default.nix

diff --git a/pkgs/by-name/gw/gwe/package.nix b/pkgs/by-name/gw/gwe/package.nix
new file mode 100644
index 000000000000..848df337bc3d
--- /dev/null
+++ b/pkgs/by-name/gw/gwe/package.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  wrapGAppsHook3,
+  pkg-config,
+  meson,
+  ninja,
+  cmake,
+  gobject-introspection,
+  desktop-file-utils,
+  python3,
+  gtk3,
+  libdazzle,
+  libappindicator-gtk3,
+  libnotify,
+  linuxPackages,
+}:
+
+let
+  pythonEnv = python3.withPackages (
+    pypkgs: with pypkgs; [
+      injector
+      matplotlib
+      peewee
+      pynvml
+      pygobject3
+      xlib
+      pyxdg
+      requests
+      rx
+      gtk3
+      reactivex
+      setuptools
+    ]
+  );
+  nvidia_x11 = linuxPackages.nvidia_x11;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gwe";
+  version = "0.15.9";
+
+  src = fetchFromGitLab {
+    owner = "leinardi";
+    repo = "gwe";
+    tag = finalAttrs.version;
+    hash = "sha256-agq967QN1nsAOn+1Ce64+id7UlSS/K3XGsUUihWOztk=";
+  };
+
+  prePatch = ''
+    patchShebangs scripts/{make_local_manifest,meson_post_install}.py
+
+    substituteInPlace gwe/repository/nvidia_repository.py \
+      --replace "from py3nvml import py3nvml" "import pynvml" \
+      --replace "py3nvml.py3nvml" "pynvml" \
+      --replace "py3nvml" "pynvml"
+  '';
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    pkg-config
+    meson
+    ninja
+    cmake
+    gobject-introspection
+    desktop-file-utils
+    pythonEnv
+  ];
+
+  buildInputs = [
+    gtk3
+    libdazzle
+    libappindicator-gtk3
+    libnotify
+  ];
+
+  postInstall = ''
+    mv $out/bin/gwe $out/lib/gwe-bin
+
+    makeWrapper ${pythonEnv}/bin/python $out/bin/gwe \
+      --add-flags "$out/lib/gwe-bin" \
+      --prefix LD_LIBRARY_PATH : "/run/opengl-driver/lib" \
+      --prefix PATH : "${
+        builtins.concatStringsSep ":" [
+          (lib.makeBinPath [
+            nvidia_x11
+            nvidia_x11.settings
+          ])
+          "/run/wrappers/bin"
+        ]
+      }" \
+      --unset "SHELL" \
+      ''${gappsWrapperArgs[@]}
+  '';
+
+  meta = {
+    description = "System utility designed to provide information, control the fans and overclock your NVIDIA card";
+    homepage = "https://gitlab.com/leinardi/gwe";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl3Only;
+    maintainers = [ ];
+    mainProgram = "gwe";
+  };
+})
diff --git a/pkgs/tools/misc/gwe/default.nix b/pkgs/tools/misc/gwe/default.nix
deleted file mode 100644
index 97dc53555fef..000000000000
--- a/pkgs/tools/misc/gwe/default.nix
+++ /dev/null
@@ -1,103 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  wrapGAppsHook3,
-  pkg-config,
-  meson,
-  ninja,
-  cmake,
-  gobject-introspection,
-  desktop-file-utils,
-  python3,
-  gtk3,
-  libdazzle,
-  libappindicator-gtk3,
-  libnotify,
-  nvidia_x11,
-}:
-
-let
-  pythonEnv = python3.withPackages (
-    pypkgs: with pypkgs; [
-      injector
-      matplotlib
-      peewee
-      pynvml
-      pygobject3
-      xlib
-      pyxdg
-      requests
-      rx
-      gtk3
-      reactivex
-      setuptools
-    ]
-  );
-in
-stdenv.mkDerivation rec {
-  pname = "gwe";
-  version = "0.15.9";
-
-  src = fetchFromGitLab {
-    owner = "leinardi";
-    repo = pname;
-    rev = version;
-    hash = "sha256-agq967QN1nsAOn+1Ce64+id7UlSS/K3XGsUUihWOztk=";
-  };
-
-  prePatch = ''
-    patchShebangs scripts/{make_local_manifest,meson_post_install}.py
-
-    substituteInPlace gwe/repository/nvidia_repository.py \
-      --replace "from py3nvml import py3nvml" "import pynvml" \
-      --replace "py3nvml.py3nvml" "pynvml" \
-      --replace "py3nvml" "pynvml"
-  '';
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-    pkg-config
-    meson
-    ninja
-    cmake
-    gobject-introspection
-    desktop-file-utils
-    pythonEnv
-  ];
-
-  buildInputs = [
-    gtk3
-    libdazzle
-    libappindicator-gtk3
-    libnotify
-  ];
-
-  postInstall = ''
-    mv $out/bin/gwe $out/lib/gwe-bin
-
-    makeWrapper ${pythonEnv}/bin/python $out/bin/gwe \
-      --add-flags "$out/lib/gwe-bin" \
-      --prefix LD_LIBRARY_PATH : "/run/opengl-driver/lib" \
-      --prefix PATH : "${
-        builtins.concatStringsSep ":" [
-          (lib.makeBinPath [
-            nvidia_x11
-            nvidia_x11.settings
-          ])
-          "/run/wrappers/bin"
-        ]
-      }" \
-      --unset "SHELL" \
-      ''${gappsWrapperArgs[@]}
-  '';
-
-  meta = {
-    description = "System utility designed to provide information, control the fans and overclock your NVIDIA card";
-    homepage = "https://gitlab.com/leinardi/gwe";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.gpl3Only;
-    maintainers = [ ];
-    mainProgram = "gwe";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e8b248ec2a95..0c9509e23c41 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4313,10 +4313,6 @@ with pkgs;
 
   dotnetPackages = recurseIntoAttrs (callPackage ./dotnet-packages.nix { });
 
-  gwe = callPackage ../tools/misc/gwe {
-    nvidia_x11 = linuxPackages.nvidia_x11;
-  };
-
   gwt240 = callPackage ../development/compilers/gwt/2.4.0.nix { };
 
   idrisPackages = recurseIntoAttrs (
