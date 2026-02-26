From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] birdfont: migrate to by-name, fix gcc15 error by upgrading to unstable
Date: Thu, 26 Feb 2026 15:36:50 +0000
Message-ID: <494410.patch.928001986724@nixpkgs.nixlore.dev>
In-Reply-To: <494410@nixpkgs.nixlore.dev>
References: <494410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494410/commits/928001986724928cc602245b94fa8141a514da30
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/birdfont/package.nix | 79 ++++++++++++++++++++++++++++
 pkgs/tools/misc/birdfont/default.nix | 79 ----------------------------
 pkgs/top-level/all-packages.nix      |  1 -
 3 files changed, 79 insertions(+), 80 deletions(-)
 create mode 100644 pkgs/by-name/bi/birdfont/package.nix
 delete mode 100644 pkgs/tools/misc/birdfont/default.nix

diff --git a/pkgs/by-name/bi/birdfont/package.nix b/pkgs/by-name/bi/birdfont/package.nix
new file mode 100644
index 000000000000..3e5c63360d4b
--- /dev/null
+++ b/pkgs/by-name/bi/birdfont/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  python3,
+  xmlbird,
+  cairo,
+  gdk-pixbuf,
+  libgee,
+  glib,
+  gtk3,
+  webkitgtk_4_1,
+  libnotify,
+  sqlite,
+  vala,
+  gobject-introspection,
+  gsettings-desktop-schemas,
+  wrapGAppsHook3,
+  autoPatchelfHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "birdfont";
+  version = "2.33.6-unstable-2025-11-23";
+
+  src = fetchFromGitHub {
+    owner = "johanmattssonm";
+    repo = "birdfont";
+    rev = "9865e6611e0bf00cbc5742ae1aab6eca4d04f072";
+    hash = "sha256-ZKnMBLjjoEHGKWGT3gJZ2BId48rOAYjygv3JeS9VKro=";
+  };
+
+  nativeBuildInputs = [
+    python3
+    pkg-config
+    vala
+    gobject-introspection
+    wrapGAppsHook3
+    autoPatchelfHook
+  ];
+  buildInputs = [
+    xmlbird
+    libgee
+    cairo
+    gdk-pixbuf
+    glib
+    gtk3
+    webkitgtk_4_1
+    libnotify
+    sqlite
+    gsettings-desktop-schemas
+  ];
+
+  postPatch = ''
+    substituteInPlace install.py \
+      --replace 'platform.version()' '"Nix"'
+
+    patchShebangs .
+  '';
+
+  buildPhase = "./build.py";
+
+  installPhase = "./install.py";
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [ "--version=branch" ];
+    };
+  };
+
+  meta = {
+    description = "Font editor which can generate fonts in TTF, EOT, SVG and BIRDFONT format";
+    homepage = "https://birdfont.org";
+    license = lib.licenses.gpl3;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/tools/misc/birdfont/default.nix b/pkgs/tools/misc/birdfont/default.nix
deleted file mode 100644
index 21c66ec8f6c8..000000000000
--- a/pkgs/tools/misc/birdfont/default.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  python3,
-  xmlbird,
-  cairo,
-  gdk-pixbuf,
-  libgee,
-  glib,
-  gtk3,
-  webkitgtk_4_1,
-  libnotify,
-  sqlite,
-  vala,
-  gobject-introspection,
-  gsettings-desktop-schemas,
-  wrapGAppsHook3,
-  autoPatchelfHook,
-  nix-update-script,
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
-    sha256 = "sha256-7xVjY/yH7pMlUBpQc5Gb4t4My24Mx5KkARVp2KSr+Iw=";
-  };
-
-  nativeBuildInputs = [
-    python3
-    pkg-config
-    vala
-    gobject-introspection
-    wrapGAppsHook3
-    autoPatchelfHook
-  ];
-  buildInputs = [
-    xmlbird
-    libgee
-    cairo
-    gdk-pixbuf
-    glib
-    gtk3
-    webkitgtk_4_1
-    libnotify
-    sqlite
-    gsettings-desktop-schemas
-  ];
-
-  postPatch = ''
-    substituteInPlace install.py \
-      --replace 'platform.version()' '"Nix"'
-
-    patchShebangs .
-  '';
-
-  buildPhase = "./build.py";
-
-  installPhase = "./install.py";
-
-  passthru = {
-    updateScript = nix-update-script {
-      extraArgs = [ "--version=branch" ];
-    };
-  };
-
-  meta = {
-    description = "Font editor which can generate fonts in TTF, EOT, SVG and BIRDFONT format";
-    homepage = "https://birdfont.org";
-    license = lib.licenses.gpl3;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d5e2785c51cd..f587078a2bcb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1962,7 +1962,6 @@ with pkgs;
 
   binlore = callPackage ../development/tools/analysis/binlore { };
 
-  birdfont = callPackage ../tools/misc/birdfont { };
   xmlbird = callPackage ../tools/misc/birdfont/xmlbird.nix { stdenv = gccStdenv; };
 
   bmrsa = callPackage ../tools/security/bmrsa/11.nix { };
