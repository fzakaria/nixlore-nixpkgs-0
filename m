From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] proton-vpn/linux: 4.16.5 -> 4.19.0
Date: Tue, 11 Aug 2026 15:29:16 +0000
Message-ID: <551532.patch.a3e6c67ffcec@nixpkgs.nixlore.dev>
In-Reply-To: <551532@nixpkgs.nixlore.dev>
References: <551532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551532/commits/a3e6c67ffcecc5c692bccd13de714946c2b2edd9
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/pr/proton-vpn/linux.nix   | 45 +++++++++++++++++++-------
 pkgs/by-name/pr/proton-vpn/package.nix |  5 ++-
 2 files changed, 37 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/pr/proton-vpn/linux.nix b/pkgs/by-name/pr/proton-vpn/linux.nix
index 48ff8f371143..9221d5fea6fd 100644
--- a/pkgs/by-name/pr/proton-vpn/linux.nix
+++ b/pkgs/by-name/pr/proton-vpn/linux.nix
@@ -3,6 +3,7 @@
   meta,
   python3Packages,
   fetchFromGitHub,
+  gettext,
   gobject-introspection,
   libappindicator,
   libayatana-appindicator,
@@ -11,20 +12,23 @@
   writableTmpDirAsHomeHook,
   nix-update-script,
   withIndicator ? true,
+  withSplitTunneling ? false,
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "proton-vpn";
-  version = "4.16.5";
+  version = "4.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "proton-vpn-gtk-app";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wClBUF5bz+bVt9w7LQGfU3mKnEtgax8GXnGNyH2/obU=";
+    hash = "sha256-uwDmlaOSdnrqC1G1gjbcZGzVh/iJp7K7E0gpkPPlvns=";
   };
 
   nativeBuildInputs = [
+    # Compiles the application's .po translation files
+    gettext
     # Needed for the NM namespace
     gobject-introspection
     wrapGAppsHook4
@@ -44,16 +48,22 @@ python3Packages.buildPythonApplication (finalAttrs: {
     setuptools
   ];
 
-  dependencies = with python3Packages; [
-    dbus-python
-    packaging
-    proton-core
-    proton-keyring-linux
-    proton-vpn-api-core
-    proton-vpn-local-agent
-    pycairo
-    pygobject3
-  ];
+  dependencies =
+    with python3Packages;
+    [
+      dbus-python
+      distro
+      packaging
+      proton-core
+      proton-keyring-linux
+      proton-vpn-api-core
+      requests
+      pycairo
+      pygobject3
+    ]
+    ++ lib.optionals withSplitTunneling [
+      proton-vpn-daemon
+    ];
 
   dontWrapGApps = true;
 
@@ -83,10 +93,21 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ]);
 
   disabledTestPaths = [
+    # Segmentation fault while creating GTK demo screens in a headless build
+    "tests/unit/demo"
     # Segmentation fault during widgets tests
     "tests/unit/widgets"
     # Segmentation fault during GObject signal test
     "tests/unit/utils/test_safe_signal_connect.py"
+    # Creates GTK widgets and segfaults without a display
+    "tests/unit/utils/test_entry.py"
+    "tests/unit/utils/test_window.py"
+    "tests/unit/test_dark_colour_scheme.py"
+  ];
+
+  disabledTests = [
+    # Requires a GDK display to register stylesheets.
+    "test_high_contrast_toggle"
   ];
 
   passthru.updateScript = nix-update-script { };
diff --git a/pkgs/by-name/pr/proton-vpn/package.nix b/pkgs/by-name/pr/proton-vpn/package.nix
index eede75a250e9..f2ec694b50d8 100644
--- a/pkgs/by-name/pr/proton-vpn/package.nix
+++ b/pkgs/by-name/pr/proton-vpn/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   callPackage,
+  withSplitTunneling ? false,
 }:
 let
   meta = {
@@ -18,4 +19,6 @@ in
 if stdenv.hostPlatform.isDarwin then
   callPackage ./darwin.nix { inherit meta; }
 else
-  callPackage ./linux.nix { inherit meta; }
+  callPackage ./linux.nix {
+    inherit meta withSplitTunneling;
+  }
