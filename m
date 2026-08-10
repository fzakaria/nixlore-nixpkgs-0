From: "Mats" <mats@mats.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steamos-devkit: 0.20240216.0 -> 0.20260803.0
Date: Mon, 10 Aug 2026 15:54:40 +0000
Message-ID: <551182.patch.4643e0015898@nixpkgs.nixlore.dev>
In-Reply-To: <551182@nixpkgs.nixlore.dev>
References: <551182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551182/commits/4643e0015898035c36bd1a59978a4b7d6865f9e6
X-GitHub-Login: Myaats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...-make-steamos-devkit-root-relocatable.diff | 20 ++++++
 pkgs/by-name/st/steamos-devkit/package.nix    | 71 +++++++++++++++----
 2 files changed, 79 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/by-name/st/steamos-devkit/0001-make-steamos-devkit-root-relocatable.diff

diff --git a/pkgs/by-name/st/steamos-devkit/0001-make-steamos-devkit-root-relocatable.diff b/pkgs/by-name/st/steamos-devkit/0001-make-steamos-devkit-root-relocatable.diff
new file mode 100644
index 000000000000..ab6f0fcbb480
--- /dev/null
+++ b/pkgs/by-name/st/steamos-devkit/0001-make-steamos-devkit-root-relocatable.diff
@@ -0,0 +1,20 @@
+diff --git a/devkit_client/__init__.py b/devkit_client/__init__.py
+index caebe81..3432aff 100644
+--- a/devkit_client/__init__.py
++++ b/devkit_client/__init__.py
+@@ -147,14 +147,7 @@ ASCII_LOWERCASE = str.maketrans(string.ascii_uppercase,
+ REQUEST_TIMEOUT = 5
+ 
+ # Root of the installation - do not use getcwd!
+-if getattr(sys, 'frozen', False):
+-    ROOT_DIR = os.path.dirname(os.path.abspath(sys.executable))
+-else:
+-    ROOT_DIR = os.path.abspath(
+-        os.path.join(
+-            os.path.dirname(__file__), '..'
+-        )
+-    )
++ROOT_DIR = @ROOT_DIR@
+ 
+ REBOOT_NOW = '/usr/bin/steamos-polkit-helpers/steamos-reboot-now'
+ 
diff --git a/pkgs/by-name/st/steamos-devkit/package.nix b/pkgs/by-name/st/steamos-devkit/package.nix
index 6019fc719764..37da9ca0d436 100644
--- a/pkgs/by-name/st/steamos-devkit/package.nix
+++ b/pkgs/by-name/st/steamos-devkit/package.nix
@@ -7,24 +7,26 @@
   makeDesktopItem,
   pkg-config,
   SDL2,
+  which,
+  yad,
 }:
 let
-  # steamos-devkit requires a build of the unreleased pyimgui 2.0 branch, move to pythonPackages when 2.0 is released.
+  # see pyproject.toml in steamos-devkit
   pyimgui = python3.pkgs.buildPythonPackage {
     pname = "pyimgui";
-    version = "2.0.0";
+    version = "2.0.0-dev";
     format = "setuptools";
 
     src = fetchFromGitHub {
       owner = "pyimgui";
       repo = "pyimgui";
-      rev = "2.0.0";
+      rev = "5842ee415f9357a9418cc8341d621b6e1e2aaddd";
       fetchSubmodules = true;
-      sha256 = "sha256-sw/bLTdrnPhBhrnk5yyXCbEK4kMo+PdEvoMJ9aaZbsE=";
+      sha256 = "sha256-YuDLzm5QKuDjmcGHVbqxP5GwBFCvmBLYtPlKoHxZu6U=";
     };
 
     nativeBuildInputs = with python3.pkgs; [
-      cython_0
+      cython
       pkg-config
       SDL2
     ];
@@ -39,6 +41,33 @@ let
     doCheck = false;
     pythonImportsCheck = [ "imgui" ];
   };
+
+  # see pyproject.toml in steamos-devkit
+  xdialog = python3.pkgs.buildPythonPackage rec {
+    pname = "xdialog";
+    version = "c55ca29e69b124818a960d55e3ca0c7e559a8dda";
+    format = "setuptools";
+
+    src = fetchFromGitHub {
+      owner = "TTimo";
+      repo = "xdialog";
+      rev = version;
+      fetchSubmodules = true;
+      sha256 = "sha256-oSekemXXofQFSBa6UqiuW8311sgV6JSb4vInBJEvVu0=";
+    };
+
+    postPatch = ''
+      substituteInPlace xdialog/__init__.py --replace-fail "'which'" "'${which}/bin/which'"
+      substituteInPlace xdialog/__init__.py --replace-fail "'yad'" "'${yad}/bin/yad'"
+    '';
+
+    buildInputs = [
+      copyDesktopItems
+    ];
+
+    pythonImportsCheck = [ "xdialog" ];
+  };
+
   steamos-devkit-script = ''
     #!${python3.interpreter}
     import os
@@ -58,33 +87,37 @@ let
 in
 python3.pkgs.buildPythonPackage rec {
   pname = "steamos-devkit";
-  version = "0.20240216.0";
-  format = "setuptools";
+  version = "0.20260803.0";
+  pyproject = true;
 
   src = fetchFromGitLab {
     domain = "gitlab.steamos.cloud";
     owner = "devkit";
     repo = "steamos-devkit";
     rev = "v${version}";
-    sha256 = "sha256-eOtESkGMIjcijAFITOcYKPsXH6xH/Xcj9D+OItMqebM=";
+    sha256 = "sha256-gMeOVn5aMSlyLQ2CLCsdbPn0UZCi4otOFVGakAl7+T8=";
   };
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
     appdirs
     bcrypt
     cffi
     cryptography
     idna
     ifaddr
-    netifaces
+    netifaces-plus
     numpy
     paramiko
     pycparser
     pyimgui
     pynacl
     pysdl2
+    setuptools
+    shiv
     signalslot
     six
+    xdialog
+    zeroconf
   ];
 
   nativeBuildInputs = [
@@ -102,11 +135,22 @@ python3.pkgs.buildPythonPackage rec {
     ln -s $prevRoot/setup/shiv-linux-setup.py $sourceRoot/setup.py
   '';
 
+  patches = [
+    ./0001-make-steamos-devkit-root-relocatable.diff
+  ];
+
+  postPatch = ''
+    # Move ROOT_DIR from bin to share/steamos-devkit
+    substituteInPlace devkit_client/__init__.py --replace-fail "@ROOT_DIR@" "'$out/share/steamos-devkit'"
+  '';
+
   postInstall = ''
     mkdir -p $out/bin
+    mkdir -p $out/share/steamos-devkit
 
-    # These are various assets like scripts that steamos-devkit will copy to the remote device
-    cp -R ./devkit-utils $out/${python3.sitePackages}/devkit-utils
+    # These are various assets like scripts that steamos-devkit requires
+    cp -R ./devkit-utils $out/share/steamos-devkit/devkit-utils
+    cp -R ./logo-steamdeck-256.tga $out/share/steamos-devkit
 
     # writeScript + symlink will be ignored by wrapPythonPrograms
     # Copying it is undesirable too, just write it directly to a script instead
@@ -120,6 +164,9 @@ python3.pkgs.buildPythonPackage rec {
   doCheck = false;
   pythonImportsCheck = [ "devkit_client" ];
 
+  # importlib.metadata.PackageNotFoundError: No package metadata was found for steamos-devkit
+  dontCheckPythonMetadata = true;
+
   desktopItems = [
     (makeDesktopItem {
       name = "SteamOS-Devkit";
