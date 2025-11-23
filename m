From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] plata-theme: move to pkgs/by-name
Date: Sun, 23 Nov 2025 19:24:28 +0000
Message-ID: <464354.patch.b7bc4555f64b@nixpkgs.nixlore.dev>
In-Reply-To: <464354@nixpkgs.nixlore.dev>
References: <464354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464354/commits/b7bc4555f64b3115616fca5d514ad518b3e6edba
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plata-theme/package.nix | 109 ++++++++++++++++++++++++
 pkgs/data/themes/plata/default.nix      | 109 ------------------------
 pkgs/top-level/all-packages.nix         |   4 -
 3 files changed, 109 insertions(+), 113 deletions(-)
 create mode 100644 pkgs/by-name/pl/plata-theme/package.nix
 delete mode 100644 pkgs/data/themes/plata/default.nix

diff --git a/pkgs/by-name/pl/plata-theme/package.nix b/pkgs/by-name/pl/plata-theme/package.nix
new file mode 100644
index 000000000000..23a82e148f61
--- /dev/null
+++ b/pkgs/by-name/pl/plata-theme/package.nix
@@ -0,0 +1,109 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  autoreconfHook,
+  pkg-config,
+  parallel,
+  sassc,
+  inkscape,
+  libxml2,
+  glib,
+  gtk_engines,
+  gtk-engine-murrine,
+  cinnamonSupport ? true,
+  gnomeFlashbackSupport ? true,
+  gnomeShellSupport ? true,
+  openboxSupport ? true,
+  xfceSupport ? true,
+  mateSupport ? true,
+  gtk3,
+  mate,
+  gtkNextSupport ? false,
+  plankSupport ? false,
+  steamSupport ? false,
+  telegramSupport ? false,
+  zip,
+  tweetdeckSupport ? false,
+  selectionColor ? null, # Primary color for 'selected-items' (Default: #3F51B5 = Indigo500)
+  accentColor ? null, # Secondary color for notifications and OSDs (Default: #7986CB = Indigo300)
+  suggestionColor ? null, # Secondary color for 'suggested' buttons (Default: #673AB7 = DPurple500)
+  destructionColor ? null, # Tertiary color for 'destructive' buttons (Default: #F44336 = Red500)
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "plata-theme";
+  version = "0.9.9";
+
+  src = fetchFromGitLab {
+    owner = "tista500";
+    repo = "plata-theme";
+    rev = finalAttrs.version;
+    hash = "sha256-08Xsnef7LU5NFiDC8Jdve9zqFJYbgKX+cl5mhtOmm8c=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    parallel
+    sassc
+    inkscape
+    libxml2
+    glib
+  ]
+  ++ lib.optionals mateSupport [
+    gtk3
+    mate.marco
+  ]
+  ++ lib.optional telegramSupport zip;
+
+  buildInputs = [ gtk_engines ];
+
+  propagatedUserEnvPkgs = [
+    gtk-engine-murrine
+  ];
+
+  postPatch = "patchShebangs .";
+
+  configureFlags =
+    let
+      inherit (lib) enableFeature optional;
+      withOptional = value: feat: optional (value != null) "--with-${feat}=${value}";
+    in
+    [
+      "--enable-parallel"
+      (enableFeature cinnamonSupport "cinnamon")
+      (enableFeature gnomeFlashbackSupport "flashback")
+      (enableFeature gnomeShellSupport "gnome")
+      (enableFeature openboxSupport "openbox")
+      (enableFeature xfceSupport "xfce")
+      (enableFeature mateSupport "mate")
+      (enableFeature gtkNextSupport "gtk_next")
+      (enableFeature plankSupport "plank")
+      (enableFeature steamSupport "airforsteam")
+      (enableFeature telegramSupport "telegram")
+      (enableFeature tweetdeckSupport "tweetdeck")
+    ]
+    ++ (withOptional selectionColor "selection_color")
+    ++ (withOptional accentColor "accent_color")
+    ++ (withOptional suggestionColor "suggestion_color")
+    ++ (withOptional destructionColor "destruction_color");
+
+  postInstall = ''
+    for dest in $out/share/gtksourceview-{3.0,4}/styles; do
+      mkdir -p $dest
+      cp $out/share/themes/Plata-{Noir,Lumine}/gtksourceview/*.xml $dest
+    done
+  '';
+
+  meta = {
+    description = "GTK theme based on Material Design Refresh";
+    homepage = "https://gitlab.com/tista500/plata-theme";
+    license = with lib.licenses; [
+      gpl2Plus
+      cc-by-sa-40
+    ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ tadfisher ];
+  };
+})
diff --git a/pkgs/data/themes/plata/default.nix b/pkgs/data/themes/plata/default.nix
deleted file mode 100644
index 405c818d7ff9..000000000000
--- a/pkgs/data/themes/plata/default.nix
+++ /dev/null
@@ -1,109 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  autoreconfHook,
-  pkg-config,
-  parallel,
-  sassc,
-  inkscape,
-  libxml2,
-  glib,
-  gtk_engines,
-  gtk-engine-murrine,
-  cinnamonSupport ? true,
-  gnomeFlashbackSupport ? true,
-  gnomeShellSupport ? true,
-  openboxSupport ? true,
-  xfceSupport ? true,
-  mateSupport ? true,
-  gtk3,
-  marco,
-  gtkNextSupport ? false,
-  plankSupport ? false,
-  steamSupport ? false,
-  telegramSupport ? false,
-  zip,
-  tweetdeckSupport ? false,
-  selectionColor ? null, # Primary color for 'selected-items' (Default: #3F51B5 = Indigo500)
-  accentColor ? null, # Secondary color for notifications and OSDs (Default: #7986CB = Indigo300)
-  suggestionColor ? null, # Secondary color for 'suggested' buttons (Default: #673AB7 = DPurple500)
-  destructionColor ? null, # Tertiary color for 'destructive' buttons (Default: #F44336 = Red500)
-}:
-
-stdenv.mkDerivation rec {
-  pname = "plata-theme";
-  version = "0.9.9";
-
-  src = fetchFromGitLab {
-    owner = "tista500";
-    repo = "plata-theme";
-    rev = version;
-    sha256 = "1iwvlv9qcrjyfbzab00vjqafmp3vdybz1hi02r6lwbgvwyfyrifk";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    parallel
-    sassc
-    inkscape
-    libxml2
-    glib
-  ]
-  ++ lib.optionals mateSupport [
-    gtk3
-    marco
-  ]
-  ++ lib.optional telegramSupport zip;
-
-  buildInputs = [ gtk_engines ];
-
-  propagatedUserEnvPkgs = [
-    gtk-engine-murrine
-  ];
-
-  postPatch = "patchShebangs .";
-
-  configureFlags =
-    let
-      inherit (lib) enableFeature optional;
-      withOptional = value: feat: optional (value != null) "--with-${feat}=${value}";
-    in
-    [
-      "--enable-parallel"
-      (enableFeature cinnamonSupport "cinnamon")
-      (enableFeature gnomeFlashbackSupport "flashback")
-      (enableFeature gnomeShellSupport "gnome")
-      (enableFeature openboxSupport "openbox")
-      (enableFeature xfceSupport "xfce")
-      (enableFeature mateSupport "mate")
-      (enableFeature gtkNextSupport "gtk_next")
-      (enableFeature plankSupport "plank")
-      (enableFeature steamSupport "airforsteam")
-      (enableFeature telegramSupport "telegram")
-      (enableFeature tweetdeckSupport "tweetdeck")
-    ]
-    ++ (withOptional selectionColor "selection_color")
-    ++ (withOptional accentColor "accent_color")
-    ++ (withOptional suggestionColor "suggestion_color")
-    ++ (withOptional destructionColor "destruction_color");
-
-  postInstall = ''
-    for dest in $out/share/gtksourceview-{3.0,4}/styles; do
-      mkdir -p $dest
-      cp $out/share/themes/Plata-{Noir,Lumine}/gtksourceview/*.xml $dest
-    done
-  '';
-
-  meta = with lib; {
-    description = "GTK theme based on Material Design Refresh";
-    homepage = "https://gitlab.com/tista500/plata-theme";
-    license = with licenses; [
-      gpl2
-      cc-by-sa-40
-    ];
-    platforms = platforms.linux;
-    maintainers = [ maintainers.tadfisher ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 13e6e35d8b7a..67a873a46d68 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10499,10 +10499,6 @@ with pkgs;
 
   papis = with python3Packages; toPythonApplication papis;
 
-  plata-theme = callPackage ../data/themes/plata {
-    inherit (mate) marco;
-  };
-
   polychromatic = qt6Packages.callPackage ../applications/misc/polychromatic { };
 
   qogir-kde = libsForQt5.callPackage ../data/themes/qogir-kde { };
