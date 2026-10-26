From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdePackages: split qtWrapperArgs properly
Date: Mon, 26 Oct 2026 18:23:49 +0000
Message-ID: <579330.patch.9cb07d63398e@nixpkgs.nixlore.dev>
In-Reply-To: <579330@nixpkgs.nixlore.dev>
References: <579330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579330/commits/9cb07d63398e39fb23f955c4004d106f0d0943e2
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also enable __structuredAttrs in touched packages
---
 pkgs/kde/gear/audiotube/default.nix         |  8 +++++++-
 pkgs/kde/gear/k3b/default.nix               | 20 +++++++++++++-------
 pkgs/kde/gear/kamoso/default.nix            |  8 +++++++-
 pkgs/kde/gear/kcachegrind/default.nix       |  7 ++++++-
 pkgs/kde/gear/kdenlive/default.nix          |  6 +++++-
 pkgs/kde/gear/kdepim-runtime/default.nix    | 15 +++++++++------
 pkgs/kde/gear/kmahjongg/default.nix         | 10 +++++++++-
 pkgs/kde/gear/kpat/default.nix              | 10 +++++++++-
 pkgs/kde/misc/glaxnimate/default.nix        | 15 +++++++++------
 pkgs/kde/plasma/kwin/default.nix            |  6 +++++-
 pkgs/kde/plasma/plasma-desktop/default.nix  |  9 ++++++++-
 pkgs/kde/plasma/plasma-keyboard/default.nix |  6 +++++-
 12 files changed, 92 insertions(+), 28 deletions(-)

diff --git a/pkgs/kde/gear/audiotube/default.nix b/pkgs/kde/gear/audiotube/default.nix
index 1d0c223d6685..989d90cb4031 100644
--- a/pkgs/kde/gear/audiotube/default.nix
+++ b/pkgs/kde/gear/audiotube/default.nix
@@ -26,6 +26,8 @@ in
 mkKdeDerivation {
   pname = "audiotube";
 
+  __structuredAttrs = true;
+
   extraNativeBuildInputs = [
     ps.pybind11
   ];
@@ -49,7 +51,11 @@ mkKdeDerivation {
   ++ pythonDeps;
 
   qtWrapperArgs = [
-    "--prefix PYTHONPATH : ${ps.makePythonPath pythonDeps}"
+    "--prefix"
+    "PYTHONPATH"
+    ":"
+    (ps.makePythonPath pythonDeps)
   ];
+
   meta.mainProgram = "audiotube";
 }
diff --git a/pkgs/kde/gear/k3b/default.nix b/pkgs/kde/gear/k3b/default.nix
index 35375253a8d1..a389756decce 100644
--- a/pkgs/kde/gear/k3b/default.nix
+++ b/pkgs/kde/gear/k3b/default.nix
@@ -24,6 +24,8 @@
 mkKdeDerivation {
   pname = "k3b";
 
+  __structuredAttrs = true;
+
   extraNativeBuildInputs = [
     pkg-config
     shared-mime-info
@@ -42,7 +44,10 @@ mkKdeDerivation {
   ];
 
   qtWrapperArgs = [
-    "--prefix PATH : /run/wrappers/bin:${
+    "--prefix"
+    "PATH"
+    ":"
+    "/run/wrappers/bin:${
       lib.makeBinPath [
         cdrdao
         cdrtools
@@ -56,12 +61,13 @@ mkKdeDerivation {
     }"
 
     # FIXME: this should really be done with patchelf --add-rpath, but it breaks the binary somehow
-    "--prefix LD_LIBRARY_PATH : ${
-      lib.makeLibraryPath [
-        cdparanoia
-        libdvdcss
-      ]
-    }"
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    (lib.makeLibraryPath [
+      cdparanoia
+      libdvdcss
+    ])
   ];
 
   meta.mainProgram = "k3b";
diff --git a/pkgs/kde/gear/kamoso/default.nix b/pkgs/kde/gear/kamoso/default.nix
index 160eacf6ac7a..73ddb2997399 100644
--- a/pkgs/kde/gear/kamoso/default.nix
+++ b/pkgs/kde/gear/kamoso/default.nix
@@ -8,6 +8,8 @@
 mkKdeDerivation {
   pname = "kamoso";
 
+  __structuredAttrs = true;
+
   extraNativeBuildInputs = [ pkg-config ];
   extraBuildInputs = [
     kirigami-addons
@@ -16,7 +18,11 @@ mkKdeDerivation {
     gst_all_1.gst-plugins-bad
   ];
 
-  qtWrapperArgs = [ "--set FREI0R_PATH ${frei0r}/lib/frei0r-1" ];
+  qtWrapperArgs = [
+    "--set"
+    "FREI0R_PATH"
+    "${frei0r}/lib/frei0r-1"
+  ];
 
   preFixup = ''
     qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
diff --git a/pkgs/kde/gear/kcachegrind/default.nix b/pkgs/kde/gear/kcachegrind/default.nix
index d657c059ca22..eef76614dec0 100644
--- a/pkgs/kde/gear/kcachegrind/default.nix
+++ b/pkgs/kde/gear/kcachegrind/default.nix
@@ -7,9 +7,14 @@
 mkKdeDerivation {
   pname = "kcachegrind";
 
+  __structuredAttrs = true;
+
   extraNativeBuildInputs = [ qttools ];
 
   qtWrapperArgs = [
-    "--suffix PATH : ${lib.makeBinPath [ graphviz ]}"
+    "--suffix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ graphviz ])
   ];
 }
diff --git a/pkgs/kde/gear/kdenlive/default.nix b/pkgs/kde/gear/kdenlive/default.nix
index c7f691ea7147..f372a4512bd6 100644
--- a/pkgs/kde/gear/kdenlive/default.nix
+++ b/pkgs/kde/gear/kdenlive/default.nix
@@ -21,6 +21,8 @@
 mkKdeDerivation {
   pname = "kdenlive";
 
+  __structuredAttrs = true;
+
   patches = [
     (replaceVars ./dependency-paths.patch {
       inherit mlt glaxnimate;
@@ -57,7 +59,9 @@ mkKdeDerivation {
   ];
 
   qtWrapperArgs = [
-    "--set FREI0R_PATH ${frei0r}/lib/frei0r-1"
+    "--set"
+    "FREI0R_PATH"
+    "${frei0r}/lib/frei0r-1"
   ];
 
   meta.mainProgram = "kdenlive";
diff --git a/pkgs/kde/gear/kdepim-runtime/default.nix b/pkgs/kde/gear/kdepim-runtime/default.nix
index e3cd581afcd5..b0bf577bb946 100644
--- a/pkgs/kde/gear/kdepim-runtime/default.nix
+++ b/pkgs/kde/gear/kdepim-runtime/default.nix
@@ -14,6 +14,8 @@
 mkKdeDerivation {
   pname = "kdepim-runtime";
 
+  __structuredAttrs = true;
+
   extraNativeBuildInputs = [
     pkg-config
     shared-mime-info
@@ -29,11 +31,12 @@ mkKdeDerivation {
   ];
 
   qtWrapperArgs = [
-    "--prefix SASL_PATH : ${
-      lib.makeSearchPath "lib/sasl2" [
-        cyrus_sasl.out
-        libkgapi
-      ]
-    }"
+    "--prefix"
+    "SASL_PATH"
+    ":"
+    (lib.makeSearchPath "lib/sasl2" [
+      cyrus_sasl.out
+      libkgapi
+    ])
   ];
 }
diff --git a/pkgs/kde/gear/kmahjongg/default.nix b/pkgs/kde/gear/kmahjongg/default.nix
index 1816b16f283c..45cd2b933cff 100644
--- a/pkgs/kde/gear/kmahjongg/default.nix
+++ b/pkgs/kde/gear/kmahjongg/default.nix
@@ -7,11 +7,19 @@
 mkKdeDerivation {
   pname = "kmahjongg";
 
+  __structuredAttrs = true;
+
   extraBuildInputs = [
     qtdeclarative
     qtsvg
   ];
 
-  qtWrapperArgs = [ "--prefix XDG_DATA_DIRS : ${libkmahjongg}/share" ];
+  qtWrapperArgs = [
+    "--prefix"
+    "XDG_DATA_DIRS"
+    ":"
+    "${libkmahjongg}/share"
+  ];
+
   meta.mainProgram = "kmahjongg";
 }
diff --git a/pkgs/kde/gear/kpat/default.nix b/pkgs/kde/gear/kpat/default.nix
index 0462c8c4f9aa..d50b2b8e7466 100644
--- a/pkgs/kde/gear/kpat/default.nix
+++ b/pkgs/kde/gear/kpat/default.nix
@@ -10,6 +10,8 @@
 mkKdeDerivation {
   pname = "kpat";
 
+  __structuredAttrs = true;
+
   extraNativeBuildInputs = [
     _7zz
     shared-mime-info
@@ -20,6 +22,12 @@ mkKdeDerivation {
     freecell-solver
   ];
 
-  qtWrapperArgs = [ "--prefix XDG_DATA_DIRS : ${libkdegames}/share" ];
+  qtWrapperArgs = [
+    "--prefix"
+    "XDG_DATA_DIRS"
+    ":"
+    "${libkdegames}/share"
+  ];
+
   meta.mainProgram = "kpat";
 }
diff --git a/pkgs/kde/misc/glaxnimate/default.nix b/pkgs/kde/misc/glaxnimate/default.nix
index 130589b0f34f..ded4bf89e96a 100644
--- a/pkgs/kde/misc/glaxnimate/default.nix
+++ b/pkgs/kde/misc/glaxnimate/default.nix
@@ -16,6 +16,8 @@ mkKdeDerivation rec {
   pname = "glaxnimate";
   version = "0.6.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "graphics";
@@ -34,12 +36,13 @@ mkKdeDerivation rec {
   ];
 
   qtWrapperArgs = [
-    "--prefix PYTHONPATH : ${
-      python3Packages.makePythonPath [
-        python3Packages.pillow
-        python3Packages.lottie
-      ]
-    }"
+    "--prefix"
+    "PYTHONPATH"
+    ":"
+    (python3Packages.makePythonPath [
+      python3Packages.pillow
+      python3Packages.lottie
+    ])
   ];
 
   passthru.tests.version = testers.testVersion {
diff --git a/pkgs/kde/plasma/kwin/default.nix b/pkgs/kde/plasma/kwin/default.nix
index 7f4bbb429471..334d72b4e3ca 100644
--- a/pkgs/kde/plasma/kwin/default.nix
+++ b/pkgs/kde/plasma/kwin/default.nix
@@ -22,6 +22,8 @@
 mkKdeDerivation {
   pname = "kwin";
 
+  __structuredAttrs = true;
+
   patches = [
     ./0003-plugins-qpa-allow-using-nixos-wrapper.patch
     ./0001-NixOS-Unwrap-executable-name-for-.desktop-search.patch
@@ -35,7 +37,9 @@ mkKdeDerivation {
   # TZDIR may be unset when running through the kwin_wayland wrapper,
   # but we need it for the lockscreen clock to render
   qtWrapperArgs = [
-    "--set-default TZDIR /etc/zoneinfo"
+    "--set-default"
+    "TZDIR"
+    "/etc/zoneinfo"
   ];
 
   extraNativeBuildInputs = [
diff --git a/pkgs/kde/plasma/plasma-desktop/default.nix b/pkgs/kde/plasma/plasma-desktop/default.nix
index e9fa2ec669f4..c6ead2e150a6 100644
--- a/pkgs/kde/plasma/plasma-desktop/default.nix
+++ b/pkgs/kde/plasma/plasma-desktop/default.nix
@@ -33,6 +33,8 @@ in
 mkKdeDerivation {
   pname = "plasma-desktop";
 
+  __structuredAttrs = true;
+
   patches = [
     (replaceVars ./kcm-access.patch {
       gsettings = "${gsettings-wrapper}/bin/gsettings";
@@ -64,5 +66,10 @@ mkKdeDerivation {
   ];
 
   # wrap kaccess with wrapped gsettings so it can access accessibility schemas
-  qtWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ gsettings-wrapper ]}" ];
+  qtWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ gsettings-wrapper ])
+  ];
 }
diff --git a/pkgs/kde/plasma/plasma-keyboard/default.nix b/pkgs/kde/plasma/plasma-keyboard/default.nix
index be510d3ef01d..8693f1ef6620 100644
--- a/pkgs/kde/plasma/plasma-keyboard/default.nix
+++ b/pkgs/kde/plasma/plasma-keyboard/default.nix
@@ -7,6 +7,8 @@
 mkKdeDerivation {
   pname = "plasma-keyboard";
 
+  __structuredAttrs = true;
+
   extraNativeBuildInputs = [
     pkg-config
   ];
@@ -18,7 +20,9 @@ mkKdeDerivation {
 
   qtWrapperArgs = [
     # FIXME: fix this upstream? This should probably be XDG_DATA_DIRS
-    "--set QT_VIRTUALKEYBOARD_HUNSPELL_DATA_PATH /run/current-system/sw/share/hunspell/"
+    "--set"
+    "QT_VIRTUALKEYBOARD_HUNSPELL_DATA_PATH"
+    "/run/current-system/sw/share/hunspell/"
   ];
 
   # themes rely on non-global imports
