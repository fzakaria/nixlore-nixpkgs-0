From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] astroid: move to by-name
Date: Sat, 19 Sep 2026 13:15:37 +0000
Message-ID: <564916.patch.856f5784f77d@nixpkgs.nixlore.dev>
In-Reply-To: <564916@nixpkgs.nixlore.dev>
References: <564916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564916/commits/856f5784f77dc85fe1308ec327bc0207e2360bae
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../mailreaders/astroid/default.nix           | 105 -----------------
 pkgs/by-name/as/astroid/package.nix           | 110 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   5 -
 3 files changed, 110 insertions(+), 110 deletions(-)
 delete mode 100644 pkgs/applications/networking/mailreaders/astroid/default.nix
 create mode 100644 pkgs/by-name/as/astroid/package.nix

diff --git a/pkgs/applications/networking/mailreaders/astroid/default.nix b/pkgs/applications/networking/mailreaders/astroid/default.nix
deleted file mode 100644
index d1dfbafa0dd7..000000000000
--- a/pkgs/applications/networking/mailreaders/astroid/default.nix
+++ /dev/null
@@ -1,105 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  adwaita-icon-theme,
-  gmime3,
-  webkitgtk_4_1,
-  ronn,
-  libsass,
-  notmuch,
-  boost,
-  wrapGAppsHook3,
-  glib-networking,
-  protobuf,
-  gtkmm3,
-  libpeas,
-  gsettings-desktop-schemas,
-  gobject-introspection,
-  python3,
-  fetchpatch,
-
-  # vim to be used, should support the GUI mode.
-  vim,
-
-  # additional python3 packages to be available within plugins
-  extraPythonPackages ? [ ],
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "astroid";
-  version = "0.17";
-
-  src = fetchFromGitHub {
-    owner = "astroidmail";
-    repo = "astroid";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-FDStUt989sQXX6kpqStrdjOdAMlLAepcDba9ul9tcps=";
-  };
-
-  patches = [
-    # Until next version, patch to build with boost 1.89
-    (fetchpatch {
-      url = "https://github.com/astroidmail/astroid/commit/b84962a7920aaa9b0cc4a85a0c9fd1802495b1bc.patch";
-      hash = "sha256-QO5hoWscSMcxWLjPn/NT2MaIKrgMvTJeutitm4GaKZY=";
-    })
-  ];
-
-  postPatch = ''
-    sed -i "s~gvim ~${vim}/bin/vim -g ~g" src/config.cc
-    sed -i "s~ -geom 10x10~~g" src/config.cc
-
-    # Switch to girepository-2.0
-    substituteInPlace src/plugin/gir_main.c \
-      --replace-fail "<girepository.h>" "<girepository/girepository.h>" \
-      --replace-fail "g_irepository_get_option_group" "gi_repository_get_option_group"
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    ronn
-    pkg-config
-    wrapGAppsHook3
-    gobject-introspection
-    python3
-    python3.pkgs.wrapPython
-  ];
-
-  buildInputs = [
-    gtkmm3
-    gmime3
-    webkitgtk_4_1
-    libsass
-    libpeas
-    python3
-    notmuch
-    boost
-    gsettings-desktop-schemas
-    adwaita-icon-theme
-    glib-networking
-    protobuf
-    vim
-  ];
-
-  pythonPath = with python3.pkgs; requiredPythonModules extraPythonPackages;
-  preFixup = ''
-    buildPythonPath "$out ''${pythonPath[*]}"
-    gappsWrapperArgs+=(
-      --prefix PYTHONPATH : "$program_PYTHONPATH"
-    )
-  '';
-
-  meta = {
-    homepage = "https://astroidmail.github.io/";
-    description = "GTK frontend to the notmuch mail system";
-    mainProgram = "astroid";
-    maintainers = with lib.maintainers; [
-      bdimcheff
-      SuprDewd
-    ];
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/as/astroid/package.nix b/pkgs/by-name/as/astroid/package.nix
new file mode 100644
index 000000000000..e6bd74c65af6
--- /dev/null
+++ b/pkgs/by-name/as/astroid/package.nix
@@ -0,0 +1,110 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  adwaita-icon-theme,
+  gmime3,
+  webkitgtk_4_1,
+  ronn,
+  libsass,
+  notmuch,
+  boost,
+  wrapGAppsHook3,
+  glib-networking,
+  protobuf_21,
+  gtkmm3,
+  libpeas,
+  gsettings-desktop-schemas,
+  gobject-introspection,
+  python3,
+  fetchpatch,
+
+  vim-full,
+
+  # additional python3 packages to be available within plugins
+  extraPythonPackages ? [ ],
+}:
+
+let
+  protobuf = protobuf_21;
+  # Vim to be used, should support the GUI mode.
+  vim = vim-full.override { features = "normal"; };
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "astroid";
+  version = "0.17";
+
+  src = fetchFromGitHub {
+    owner = "astroidmail";
+    repo = "astroid";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FDStUt989sQXX6kpqStrdjOdAMlLAepcDba9ul9tcps=";
+  };
+
+  patches = [
+    # Until next version, patch to build with boost 1.89
+    (fetchpatch {
+      url = "https://github.com/astroidmail/astroid/commit/b84962a7920aaa9b0cc4a85a0c9fd1802495b1bc.patch";
+      hash = "sha256-QO5hoWscSMcxWLjPn/NT2MaIKrgMvTJeutitm4GaKZY=";
+    })
+  ];
+
+  postPatch = ''
+    sed -i "s~gvim ~${vim}/bin/vim -g ~g" src/config.cc
+    sed -i "s~ -geom 10x10~~g" src/config.cc
+
+    # Switch to girepository-2.0
+    substituteInPlace src/plugin/gir_main.c \
+      --replace-fail "<girepository.h>" "<girepository/girepository.h>" \
+      --replace-fail "g_irepository_get_option_group" "gi_repository_get_option_group"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ronn
+    pkg-config
+    wrapGAppsHook3
+    gobject-introspection
+    python3
+    python3.pkgs.wrapPython
+  ];
+
+  buildInputs = [
+    gtkmm3
+    gmime3
+    webkitgtk_4_1
+    libsass
+    libpeas
+    python3
+    notmuch
+    boost
+    gsettings-desktop-schemas
+    adwaita-icon-theme
+    glib-networking
+    protobuf
+    vim
+  ];
+
+  pythonPath = with python3.pkgs; requiredPythonModules extraPythonPackages;
+  preFixup = ''
+    buildPythonPath "$out ''${pythonPath[*]}"
+    gappsWrapperArgs+=(
+      --prefix PYTHONPATH : "$program_PYTHONPATH"
+    )
+  '';
+
+  meta = {
+    homepage = "https://astroidmail.github.io/";
+    description = "GTK frontend to the notmuch mail system";
+    mainProgram = "astroid";
+    maintainers = with lib.maintainers; [
+      bdimcheff
+      SuprDewd
+    ];
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7822c324636a..71149f145788 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8262,11 +8262,6 @@ with pkgs;
 
   arelle = with python3Packages; toPythonApplication arelle;
 
-  astroid = callPackage ../applications/networking/mailreaders/astroid {
-    vim = vim-full.override { features = "normal"; };
-    protobuf = protobuf_21;
-  };
-
   audacious = audacious-bare.override { withPlugins = true; };
 
   bambootracker-qt6 = bambootracker.override { withQt6 = true; };
