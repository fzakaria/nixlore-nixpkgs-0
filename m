From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] ocs-url: migrate to pkgs/by-name
Date: Tue, 09 Dec 2025 03:32:38 +0000
Message-ID: <469165.patch.4550c31e8743@nixpkgs.nixlore.dev>
In-Reply-To: <469165@nixpkgs.nixlore.dev>
References: <469165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469165/commits/4550c31e8743aa9256a14ef4de8e73454a5e5bb6
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocs-url/package.nix | 55 +++++++++++++++++++++++++++++
 pkgs/tools/misc/ocs-url/default.nix | 55 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 --
 3 files changed, 55 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/oc/ocs-url/package.nix
 delete mode 100644 pkgs/tools/misc/ocs-url/default.nix

diff --git a/pkgs/by-name/oc/ocs-url/package.nix b/pkgs/by-name/oc/ocs-url/package.nix
new file mode 100644
index 000000000000..38dd28cc660f
--- /dev/null
+++ b/pkgs/by-name/oc/ocs-url/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  libsForQt5,
+}:
+
+let
+  version = "3.1.0";
+
+  main_src = fetchgit {
+    url = "https://www.opencode.net/dfn2/ocs-url.git";
+    rev = "release-${version}";
+    sha256 = "RvbkcSj8iUAHAEOyETwfH+3XnCCY/p8XM8LgVrZxrws=";
+  };
+
+  qtil_src = fetchgit {
+    url = "https://github.com/akiraohgaki/qtil";
+    rev = "v0.4.0";
+    sha256 = "XRSp0F7ggfkof1RNAnQU3+O9DcXDy81VR7NakITOXrw=";
+  };
+in
+
+stdenv.mkDerivation {
+  pname = "ocs-url";
+  inherit version;
+
+  srcs = [
+    main_src
+    qtil_src
+  ];
+  sourceRoot = main_src.name;
+
+  # We are NOT in $sourceRoot here
+  postUnpack = ''
+    mkdir -p $sourceRoot/lib/qtil
+    cp -r ${qtil_src.name}/* $sourceRoot/lib/qtil/
+  '';
+
+  buildInputs = with libsForQt5.qt5; [
+    qtbase
+    qtsvg
+    qtquickcontrols
+    qmake
+    wrapQtAppsHook
+  ];
+
+  meta = with lib; {
+    description = "Open Collaboration System for use with DE store websites";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ SohamG ];
+    platforms = platforms.linux;
+    mainProgram = "ocs-url";
+  };
+}
diff --git a/pkgs/tools/misc/ocs-url/default.nix b/pkgs/tools/misc/ocs-url/default.nix
deleted file mode 100644
index 38dd28cc660f..000000000000
--- a/pkgs/tools/misc/ocs-url/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  libsForQt5,
-}:
-
-let
-  version = "3.1.0";
-
-  main_src = fetchgit {
-    url = "https://www.opencode.net/dfn2/ocs-url.git";
-    rev = "release-${version}";
-    sha256 = "RvbkcSj8iUAHAEOyETwfH+3XnCCY/p8XM8LgVrZxrws=";
-  };
-
-  qtil_src = fetchgit {
-    url = "https://github.com/akiraohgaki/qtil";
-    rev = "v0.4.0";
-    sha256 = "XRSp0F7ggfkof1RNAnQU3+O9DcXDy81VR7NakITOXrw=";
-  };
-in
-
-stdenv.mkDerivation {
-  pname = "ocs-url";
-  inherit version;
-
-  srcs = [
-    main_src
-    qtil_src
-  ];
-  sourceRoot = main_src.name;
-
-  # We are NOT in $sourceRoot here
-  postUnpack = ''
-    mkdir -p $sourceRoot/lib/qtil
-    cp -r ${qtil_src.name}/* $sourceRoot/lib/qtil/
-  '';
-
-  buildInputs = with libsForQt5.qt5; [
-    qtbase
-    qtsvg
-    qtquickcontrols
-    qmake
-    wrapQtAppsHook
-  ];
-
-  meta = with lib; {
-    description = "Open Collaboration System for use with DE store websites";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ SohamG ];
-    platforms = platforms.linux;
-    mainProgram = "ocs-url";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6397d4daa346..dcab8d81a6db 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1074,8 +1074,6 @@ with pkgs;
 
   mkosi-full = mkosi.override { withQemu = true; };
 
-  ocs-url = libsForQt5.callPackage ../tools/misc/ocs-url { };
-
   openbugs = pkgsi686Linux.callPackage ../applications/science/machine-learning/openbugs { };
 
   openusd = python3Packages.openusd.override {
