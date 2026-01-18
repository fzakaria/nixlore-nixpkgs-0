From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/23] libglycin-gtk4: init (split out of libglycin)
Date: Sun, 18 Jan 2026 17:57:26 +0000
Message-ID: <481377.patch.b55a11020bbf@nixpkgs.nixlore.dev>
In-Reply-To: <481377@nixpkgs.nixlore.dev>
References: <481377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481377/commits/b55a11020bbf30f6d5fb4ffd78f06b3954d5216c
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In preparation for gdk-pixbuf switching to glycin.
---
 pkgs/by-name/ba/bazaar/package.nix            |   2 +
 pkgs/by-name/co/constrict/package.nix         |   2 +
 .../hi/highscore-unwrapped/package.nix        |   2 +
 pkgs/by-name/li/libglycin-gtk4/package.nix    | 102 ++++++++++++++++++
 pkgs/by-name/li/libglycin/package.nix         |  10 +-
 pkgs/by-name/tu/turntable/package.nix         |   2 +
 6 files changed, 116 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/li/libglycin-gtk4/package.nix

diff --git a/pkgs/by-name/ba/bazaar/package.nix b/pkgs/by-name/ba/bazaar/package.nix
index 25a2e377407e..7d3b806ad9a5 100644
--- a/pkgs/by-name/ba/bazaar/package.nix
+++ b/pkgs/by-name/ba/bazaar/package.nix
@@ -18,6 +18,7 @@
   libadwaita,
   libdex,
   libglycin,
+  libglycin-gtk4,
   libsoup_3,
   libxmlb,
   libyaml,
@@ -56,6 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     libadwaita
     libdex
     libglycin
+    libglycin-gtk4
     libsoup_3
     libxmlb
     libyaml
diff --git a/pkgs/by-name/co/constrict/package.nix b/pkgs/by-name/co/constrict/package.nix
index 8df59d9f2d9c..1b67ad4e28c3 100644
--- a/pkgs/by-name/co/constrict/package.nix
+++ b/pkgs/by-name/co/constrict/package.nix
@@ -11,6 +11,7 @@
   desktop-file-utils,
   libadwaita,
   libglycin,
+  libglycin-gtk4,
   libva-utils,
   ffmpeg,
   gst-thumbnailers,
@@ -42,6 +43,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   buildInputs = [
     libadwaita
     libglycin
+    libglycin-gtk4
   ];
 
   dependencies = [
diff --git a/pkgs/by-name/hi/highscore-unwrapped/package.nix b/pkgs/by-name/hi/highscore-unwrapped/package.nix
index 1a309c758d21..e4d44e8ed8da 100644
--- a/pkgs/by-name/hi/highscore-unwrapped/package.nix
+++ b/pkgs/by-name/hi/highscore-unwrapped/package.nix
@@ -17,6 +17,7 @@
   libadwaita,
   libarchive,
   libglycin,
+  libglycin-gtk4,
   libhighscore,
   libmanette,
   sqlite,
@@ -92,6 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
     libadwaita
     libarchive
     libglycin
+    libglycin-gtk4
     libhighscore
     libmanette-1-alpha
     sqlite
diff --git a/pkgs/by-name/li/libglycin-gtk4/package.nix b/pkgs/by-name/li/libglycin-gtk4/package.nix
new file mode 100644
index 000000000000..bc1b85315bd2
--- /dev/null
+++ b/pkgs/by-name/li/libglycin-gtk4/package.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  stdenv,
+  cargo,
+  fontconfig,
+  gi-docgen,
+  glib,
+  gobject-introspection,
+  gtk4,
+  lcms2,
+  libglycin,
+  libseccomp,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  rustPlatform,
+  rustc,
+  vala,
+  buildPackages,
+  withIntrospection ?
+    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
+    && stdenv.hostPlatform.emulatorAvailable buildPackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libglycin-gtk4";
+
+  outputs = [
+    "out"
+    "dev"
+    "devdoc"
+  ];
+
+  inherit (libglycin) version src cargoDeps;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    rustc
+    cargo
+    python3
+    rustPlatform.cargoSetupHook
+  ]
+  ++ lib.optionals withIntrospection [
+    vala
+    gi-docgen
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    fontconfig
+    glib
+    libseccomp
+    lcms2
+    gtk4
+  ];
+
+  propagatedBuildInputs = [
+    libglycin
+    gtk4
+    # TODO: these should not be required by .pc file
+    fontconfig
+    libseccomp
+    lcms2
+  ];
+
+  mesonFlags = [
+    (lib.mesonBool "glycin-loaders" false)
+    (lib.mesonBool "glycin-thumbnailer" false)
+    (lib.mesonBool "libglycin" false)
+    (lib.mesonBool "libglycin-gtk4" true)
+    (lib.mesonBool "introspection" withIntrospection)
+    (lib.mesonBool "vapi" withIntrospection)
+    (lib.mesonBool "capi_docs" withIntrospection)
+  ];
+
+  postPatch = ''
+    patchShebangs \
+      build-aux/crates-version.py
+  '';
+
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
+  meta = {
+    description = "C-Bindings to convert glycin frames to GDK Textures";
+    homepage = "https://gitlab.gnome.org/GNOME/glycin";
+    license = with lib.licenses; [
+      mpl20 # or
+      lgpl21Plus
+    ];
+    teams = [ lib.teams.gnome ];
+    platforms = lib.platforms.linux;
+    pkgConfigModules = [
+      "glycin-gtk4-1"
+    ];
+  };
+})
diff --git a/pkgs/by-name/li/libglycin/package.nix b/pkgs/by-name/li/libglycin/package.nix
index e585b4c3c916..15ea7bb02d7b 100644
--- a/pkgs/by-name/li/libglycin/package.nix
+++ b/pkgs/by-name/li/libglycin/package.nix
@@ -15,10 +15,10 @@
   glib,
   gobject-introspection,
   glycin-loaders,
+  libglycin-gtk4,
   fontconfig,
   libseccomp,
   lcms2,
-  gtk4,
   gnome,
   replaceVars,
   bubblewrap,
@@ -73,7 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
     fontconfig
     libseccomp
     lcms2
-    gtk4
   ];
 
   propagatedBuildInputs = [
@@ -88,6 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonBool "glycin-loaders" false)
     (lib.mesonBool "glycin-thumbnailer" false)
     (lib.mesonBool "libglycin" true)
+    (lib.mesonBool "libglycin-gtk4" false)
     (lib.mesonBool "introspection" withIntrospection)
     (lib.mesonBool "vapi" withIntrospection)
     (lib.mesonBool "capi_docs" withIntrospection)
@@ -146,7 +146,10 @@ stdenv.mkDerivation (finalAttrs: {
         );
 
     tests = {
-      inherit glycin-loaders;
+      inherit
+        glycin-loaders
+        libglycin-gtk4
+        ;
     };
   };
 
@@ -163,7 +166,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     pkgConfigModules = [
       "glycin-1"
-      "glycin-gtk4-1"
     ];
   };
 })
diff --git a/pkgs/by-name/tu/turntable/package.nix b/pkgs/by-name/tu/turntable/package.nix
index 078190806a3c..21adc60d0958 100644
--- a/pkgs/by-name/tu/turntable/package.nix
+++ b/pkgs/by-name/tu/turntable/package.nix
@@ -13,6 +13,7 @@
   json-glib,
   libsecret,
   libglycin,
+  libglycin-gtk4,
   glib-networking,
   glycin-loaders,
 
@@ -48,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     json-glib
     libsecret
     libglycin
+    libglycin-gtk4
     glib-networking
   ];
 
