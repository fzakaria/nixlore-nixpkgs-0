From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] birdfont,xmlbird: move to by-name
Date: Thu, 09 Apr 2026 21:54:34 +0000
Message-ID: <508450.patch.d7b13db5771c@nixpkgs.nixlore.dev>
In-Reply-To: <508450@nixpkgs.nixlore.dev>
References: <508450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508450/commits/d7b13db5771ca50b76e1a2b7645e29982775d187
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/birdfont/package.nix | 79 ++++++++++++++++++++++++++++
 pkgs/by-name/xm/xmlbird/package.nix  | 48 +++++++++++++++++
 pkgs/tools/misc/birdfont/default.nix | 79 ----------------------------
 pkgs/tools/misc/birdfont/xmlbird.nix | 48 -----------------
 pkgs/top-level/all-packages.nix      |  3 --
 5 files changed, 127 insertions(+), 130 deletions(-)
 create mode 100644 pkgs/by-name/bi/birdfont/package.nix
 create mode 100644 pkgs/by-name/xm/xmlbird/package.nix
 delete mode 100644 pkgs/tools/misc/birdfont/default.nix
 delete mode 100644 pkgs/tools/misc/birdfont/xmlbird.nix

diff --git a/pkgs/by-name/bi/birdfont/package.nix b/pkgs/by-name/bi/birdfont/package.nix
new file mode 100644
index 000000000000..390b042e5a8e
--- /dev/null
+++ b/pkgs/by-name/bi/birdfont/package.nix
@@ -0,0 +1,79 @@
+{
+  autoPatchelfHook,
+  cairo,
+  fetchFromGitHub,
+  gdk-pixbuf,
+  glib,
+  gobject-introspection,
+  gsettings-desktop-schemas,
+  gtk3,
+  lib,
+  libgee,
+  libnotify,
+  nix-update-script,
+  pkg-config,
+  python3,
+  sqlite,
+  stdenv,
+  vala,
+  webkitgtk_4_1,
+  wrapGAppsHook3,
+  xmlbird,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "birdfont";
+  version = "2.33.6";
+
+  src = fetchFromGitHub {
+    owner = "johanmattssonm";
+    repo = "birdfont";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7xVjY/yH7pMlUBpQc5Gb4t4My24Mx5KkARVp2KSr+Iw=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    gobject-introspection
+    pkg-config
+    python3
+    vala
+    wrapGAppsHook3
+  ];
+  buildInputs = [
+    cairo
+    gdk-pixbuf
+    glib
+    gsettings-desktop-schemas
+    gtk3
+    libgee
+    libnotify
+    sqlite
+    webkitgtk_4_1
+    xmlbird
+  ];
+
+  postPatch = ''
+    substituteInPlace install.py \
+      --replace-fail 'platform.version()' '"Nix"'
+
+    patchShebangs .
+  '';
+
+  # workaround gcc >= 14 incompatibilities
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17 -Wno-error=incompatible-pointer-types";
+
+  buildPhase = "./build.py";
+
+  installPhase = "./install.py";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Font editor which can generate fonts in TTF, EOT, SVG and BIRDFONT format";
+    homepage = "https://birdfont.org";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "birdfont";
+    maintainers = with lib.maintainers; [ drawbu ];
+  };
+})
diff --git a/pkgs/by-name/xm/xmlbird/package.nix b/pkgs/by-name/xm/xmlbird/package.nix
new file mode 100644
index 000000000000..b8b668ffcc40
--- /dev/null
+++ b/pkgs/by-name/xm/xmlbird/package.nix
@@ -0,0 +1,48 @@
+{
+  fetchurl,
+  glib,
+  gobject-introspection,
+  lib,
+  pkg-config,
+  python3,
+  stdenv,
+  vala,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xmlbird";
+  version = "1.2.15";
+
+  src = fetchurl {
+    url = "https://birdfont.org/xmlbird-releases/libxmlbird-${finalAttrs.version}.tar.xz";
+    hash = "sha256-8GX4ijF+AxaGGFlSxRPOAoUezRG6592jOrifz/mWTRM=";
+  };
+
+  nativeBuildInputs = [
+    gobject-introspection
+    pkg-config
+    python3
+    vala
+  ];
+
+  buildInputs = [ glib ];
+
+  postPatch = ''
+    substituteInPlace configure \
+      --replace-fail 'platform.version()' '"Nix"'
+    patchShebangs .
+  '';
+
+  configureFlags = [ "--cc=${stdenv.cc.targetPrefix}cc" ];
+
+  buildPhase = "./build.py";
+
+  installPhase = "./install.py";
+
+  meta = {
+    description = "XML parser for Vala and C programs";
+    homepage = "https://birdfont.org/xmlbird.php";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ drawbu ];
+  };
+})
diff --git a/pkgs/tools/misc/birdfont/default.nix b/pkgs/tools/misc/birdfont/default.nix
deleted file mode 100644
index 390b042e5a8e..000000000000
--- a/pkgs/tools/misc/birdfont/default.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{
-  autoPatchelfHook,
-  cairo,
-  fetchFromGitHub,
-  gdk-pixbuf,
-  glib,
-  gobject-introspection,
-  gsettings-desktop-schemas,
-  gtk3,
-  lib,
-  libgee,
-  libnotify,
-  nix-update-script,
-  pkg-config,
-  python3,
-  sqlite,
-  stdenv,
-  vala,
-  webkitgtk_4_1,
-  wrapGAppsHook3,
-  xmlbird,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "birdfont";
-  version = "2.33.6";
-
-  src = fetchFromGitHub {
-    owner = "johanmattssonm";
-    repo = "birdfont";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-7xVjY/yH7pMlUBpQc5Gb4t4My24Mx5KkARVp2KSr+Iw=";
-  };
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    gobject-introspection
-    pkg-config
-    python3
-    vala
-    wrapGAppsHook3
-  ];
-  buildInputs = [
-    cairo
-    gdk-pixbuf
-    glib
-    gsettings-desktop-schemas
-    gtk3
-    libgee
-    libnotify
-    sqlite
-    webkitgtk_4_1
-    xmlbird
-  ];
-
-  postPatch = ''
-    substituteInPlace install.py \
-      --replace-fail 'platform.version()' '"Nix"'
-
-    patchShebangs .
-  '';
-
-  # workaround gcc >= 14 incompatibilities
-  env.NIX_CFLAGS_COMPILE = "-std=gnu17 -Wno-error=incompatible-pointer-types";
-
-  buildPhase = "./build.py";
-
-  installPhase = "./install.py";
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Font editor which can generate fonts in TTF, EOT, SVG and BIRDFONT format";
-    homepage = "https://birdfont.org";
-    license = lib.licenses.gpl3Plus;
-    mainProgram = "birdfont";
-    maintainers = with lib.maintainers; [ drawbu ];
-  };
-})
diff --git a/pkgs/tools/misc/birdfont/xmlbird.nix b/pkgs/tools/misc/birdfont/xmlbird.nix
deleted file mode 100644
index b8b668ffcc40..000000000000
--- a/pkgs/tools/misc/birdfont/xmlbird.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  fetchurl,
-  glib,
-  gobject-introspection,
-  lib,
-  pkg-config,
-  python3,
-  stdenv,
-  vala,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xmlbird";
-  version = "1.2.15";
-
-  src = fetchurl {
-    url = "https://birdfont.org/xmlbird-releases/libxmlbird-${finalAttrs.version}.tar.xz";
-    hash = "sha256-8GX4ijF+AxaGGFlSxRPOAoUezRG6592jOrifz/mWTRM=";
-  };
-
-  nativeBuildInputs = [
-    gobject-introspection
-    pkg-config
-    python3
-    vala
-  ];
-
-  buildInputs = [ glib ];
-
-  postPatch = ''
-    substituteInPlace configure \
-      --replace-fail 'platform.version()' '"Nix"'
-    patchShebangs .
-  '';
-
-  configureFlags = [ "--cc=${stdenv.cc.targetPrefix}cc" ];
-
-  buildPhase = "./build.py";
-
-  installPhase = "./install.py";
-
-  meta = {
-    description = "XML parser for Vala and C programs";
-    homepage = "https://birdfont.org/xmlbird.php";
-    license = lib.licenses.lgpl3Plus;
-    maintainers = with lib.maintainers; [ drawbu ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 03cb72eb933a..ec298f9c8449 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1994,9 +1994,6 @@ with pkgs;
 
   binlore = callPackage ../development/tools/analysis/binlore { };
 
-  birdfont = callPackage ../tools/misc/birdfont { };
-  xmlbird = callPackage ../tools/misc/birdfont/xmlbird.nix { };
-
   bmrsa = callPackage ../tools/security/bmrsa/11.nix { };
 
   anystyle-cli = callPackage ../tools/misc/anystyle-cli { };
