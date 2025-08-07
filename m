From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meerk40t: migrate to by-name
Date: Thu, 07 Aug 2025 13:10:55 +0000
Message-ID: <431744.patch.190f6932af0a@nixpkgs.nixlore.dev>
In-Reply-To: <431744@nixpkgs.nixlore.dev>
References: <431744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431744/commits/190f6932af0a62fc7d61bc2a643625bc0da10626
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meerk40t: refactor package definitions and meta
---
 pkgs/applications/misc/meerk40t/camera.nix  | 40 ----------
 pkgs/applications/misc/meerk40t/default.nix | 86 ---------------------
 pkgs/by-name/me/meerk40t-camera/package.nix | 37 +++++++++
 pkgs/by-name/me/meerk40t/package.nix        | 86 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  4 -
 5 files changed, 123 insertions(+), 130 deletions(-)
 delete mode 100644 pkgs/applications/misc/meerk40t/camera.nix
 delete mode 100644 pkgs/applications/misc/meerk40t/default.nix
 create mode 100644 pkgs/by-name/me/meerk40t-camera/package.nix
 create mode 100644 pkgs/by-name/me/meerk40t/package.nix

diff --git a/pkgs/applications/misc/meerk40t/camera.nix b/pkgs/applications/misc/meerk40t/camera.nix
deleted file mode 100644
index 6e33c8077c66..000000000000
--- a/pkgs/applications/misc/meerk40t/camera.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  python3,
-  fetchPypi,
-}:
-
-let
-  inherit (python3.pkgs) buildPythonPackage;
-in
-buildPythonPackage rec {
-  pname = "meerk40t-camera";
-  version = "0.1.9";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-uGCBHdgWoorVX2XqMCg0YBweb00sQ9ZSbJe8rlGeovs=";
-  };
-
-  postPatch = ''
-    sed -i '/meerk40t/d' setup.py
-  '';
-
-  propagatedBuildInputs = with python3.pkgs; [
-    opencv4
-  ];
-
-  pythonImportsCheck = [
-    "camera"
-  ];
-
-  doCheck = false;
-
-  meta = with lib; {
-    description = "MeerK40t camera plugin";
-    license = licenses.mit;
-    homepage = "https://github.com/meerk40t/meerk40t-camera";
-    maintainers = with maintainers; [ hexa ];
-  };
-}
diff --git a/pkgs/applications/misc/meerk40t/default.nix b/pkgs/applications/misc/meerk40t/default.nix
deleted file mode 100644
index a7c9c9aa4b9f..000000000000
--- a/pkgs/applications/misc/meerk40t/default.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  meerk40t-camera,
-  python3Packages,
-  gtk3,
-  wrapGAppsHook3,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "MeerK40t";
-  version = "0.9.7930";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "meerk40t";
-    repo = pname;
-    tag = version;
-    hash = "sha256-7igY6qEHDUAyyKK+T0WFNfGPYy8VnMLYaWHyBE8EMSs=";
-  };
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-  ]
-  ++ (with python3Packages; [
-    setuptools
-  ]);
-
-  # prevent double wrapping
-  dontWrapGApps = true;
-
-  # https://github.com/meerk40t/meerk40t/blob/main/setup.py
-  propagatedBuildInputs =
-    with python3Packages;
-    [
-      meerk40t-camera
-      numpy
-      pyserial
-      pyusb
-      setuptools
-      wxpython
-    ]
-    ++ lib.flatten (lib.attrValues optional-dependencies);
-
-  optional-dependencies = with python3Packages; {
-    cam = [
-      opencv4
-    ];
-    camhead = [
-      opencv4
-    ];
-    dxf = [
-      ezdxf
-    ];
-    gui = [
-      wxpython
-      pillow
-      opencv4
-      ezdxf
-    ];
-  };
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}"
-    )
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-
-  nativeCheckInputs = with python3Packages; [
-    unittestCheckHook
-  ];
-
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
-  meta = with lib; {
-    changelog = "https://github.com/meerk40t/meerk40t/releases/tag/${src.tag}";
-    description = "MeerK40t LaserCutter Software";
-    mainProgram = "meerk40t";
-    homepage = "https://github.com/meerk40t/meerk40t";
-    license = licenses.mit;
-    maintainers = with maintainers; [ hexa ];
-  };
-}
diff --git a/pkgs/by-name/me/meerk40t-camera/package.nix b/pkgs/by-name/me/meerk40t-camera/package.nix
new file mode 100644
index 000000000000..befee442bf31
--- /dev/null
+++ b/pkgs/by-name/me/meerk40t-camera/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "meerk40t-camera";
+  version = "0.1.9";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-uGCBHdgWoorVX2XqMCg0YBweb00sQ9ZSbJe8rlGeovs=";
+  };
+
+  postPatch = ''
+    sed -i '/meerk40t/d' setup.py
+  '';
+
+  dependencies = with python3Packages; [
+    opencv4
+  ];
+
+  pythonImportsCheck = [
+    "camera"
+  ];
+
+  doCheck = false;
+
+  meta = {
+    description = "MeerK40t camera plugin";
+    license = lib.licenses.mit;
+    homepage = "https://github.com/meerk40t/meerk40t-camera";
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/by-name/me/meerk40t/package.nix b/pkgs/by-name/me/meerk40t/package.nix
new file mode 100644
index 000000000000..810655eb1d47
--- /dev/null
+++ b/pkgs/by-name/me/meerk40t/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  fetchFromGitHub,
+  meerk40t-camera,
+  python3Packages,
+  gtk3,
+  wrapGAppsHook3,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "MeerK40t";
+  version = "0.9.7930";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "meerk40t";
+    repo = "MeerK40t";
+    tag = version;
+    hash = "sha256-7igY6qEHDUAyyKK+T0WFNfGPYy8VnMLYaWHyBE8EMSs=";
+  };
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+  ]
+  ++ (with python3Packages; [
+    setuptools
+  ]);
+
+  # prevent double wrapping
+  dontWrapGApps = true;
+
+  # https://github.com/meerk40t/meerk40t/blob/main/setup.py
+  dependencies =
+    with python3Packages;
+    [
+      meerk40t-camera
+      numpy
+      pyserial
+      pyusb
+      setuptools
+      wxpython
+    ]
+    ++ lib.flatten (lib.attrValues optional-dependencies);
+
+  optional-dependencies = with python3Packages; {
+    cam = [
+      opencv4
+    ];
+    camhead = [
+      opencv4
+    ];
+    dxf = [
+      ezdxf
+    ];
+    gui = [
+      wxpython
+      pillow
+      opencv4
+      ezdxf
+    ];
+  };
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}"
+    )
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  nativeCheckInputs = with python3Packages; [
+    unittestCheckHook
+  ];
+
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  meta = {
+    changelog = "https://github.com/meerk40t/meerk40t/releases/tag/${version}";
+    description = "MeerK40t LaserCutter Software";
+    mainProgram = "meerk40t";
+    homepage = "https://github.com/meerk40t/meerk40t";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2187a7fa3929..240e00fda5e0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12306,10 +12306,6 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
 
-  meerk40t = callPackage ../applications/misc/meerk40t { };
-
-  meerk40t-camera = callPackage ../applications/misc/meerk40t/camera.nix { };
-
   libmt32emu = callPackage ../applications/audio/munt/libmt32emu.nix { };
 
   mt32emu-qt = libsForQt5.callPackage ../applications/audio/munt/mt32emu-qt.nix { };
