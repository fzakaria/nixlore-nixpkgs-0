From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pangomm_{1_4,2_48}: move to pkgs/by-name
Date: Sat, 05 Sep 2026 07:14:15 +0000
Message-ID: <560130.patch.70192709e289@nixpkgs.nixlore.dev>
In-Reply-To: <560130@nixpkgs.nixlore.dev>
References: <560130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560130/commits/70192709e2897a03eef463dae585473db7c18c19
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pangomm_2_48/1.4.nix          | 72 +++++++++++++++++++
 pkgs/by-name/pa/pangomm_2_48/package.nix      | 66 +++++++++++++++++
 pkgs/development/libraries/pangomm/2.48.nix   | 66 -----------------
 .../development/libraries/pangomm/default.nix | 72 -------------------
 pkgs/top-level/all-packages.nix               |  3 +-
 5 files changed, 139 insertions(+), 140 deletions(-)
 create mode 100644 pkgs/by-name/pa/pangomm_2_48/1.4.nix
 create mode 100644 pkgs/by-name/pa/pangomm_2_48/package.nix
 delete mode 100644 pkgs/development/libraries/pangomm/2.48.nix
 delete mode 100644 pkgs/development/libraries/pangomm/default.nix

diff --git a/pkgs/by-name/pa/pangomm_2_48/1.4.nix b/pkgs/by-name/pa/pangomm_2_48/1.4.nix
new file mode 100644
index 000000000000..f55035b0310c
--- /dev/null
+++ b/pkgs/by-name/pa/pangomm_2_48/1.4.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  meson,
+  ninja,
+  python3,
+  pango,
+  glibmm,
+  cairomm_1_0,
+  gnome,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pangomm";
+  version = "2.46.4";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/pangomm/${lib.versions.majorMinor version}/pangomm-${version}.tar.xz";
+    sha256 = "sha256-uSAWZhUmQk3kuTd/FRL1l4H0H7FsnAJn1hM7oc1o2yI=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+    python3
+  ];
+  propagatedBuildInputs = [
+    pango
+    glibmm
+    cairomm_1_0
+  ];
+
+  doCheck = true;
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "pangomm";
+      attrPath = "pangomm_1_4";
+      versionPolicy = "odd-unstable";
+      freeze = true;
+    };
+  };
+
+  meta = {
+    description = "C++ interface to the Pango text rendering library";
+    homepage = "https://www.pango.org/";
+    license = with lib.licenses; [
+      lgpl2
+      lgpl21
+    ];
+    maintainers = with lib.maintainers; [
+      raskin
+    ];
+    platforms = lib.platforms.unix;
+
+    longDescription = ''
+      Pango is a library for laying out and rendering of text, with an
+      emphasis on internationalization.  Pango can be used anywhere
+      that text layout is needed, though most of the work on Pango so
+      far has been done in the context of the GTK widget toolkit.
+      Pango forms the core of text and font handling for GTK.
+    '';
+  };
+}
diff --git a/pkgs/by-name/pa/pangomm_2_48/package.nix b/pkgs/by-name/pa/pangomm_2_48/package.nix
new file mode 100644
index 000000000000..04c7c2d0cece
--- /dev/null
+++ b/pkgs/by-name/pa/pangomm_2_48/package.nix
@@ -0,0 +1,66 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  pkg-config,
+  meson,
+  ninja,
+  python3,
+  pango,
+  glibmm_2_68,
+  cairomm_1_16,
+  gnome,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pangomm";
+  version = "2.56.2";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/pangomm/${lib.versions.majorMinor version}/pangomm-${version}.tar.xz";
+    hash = "sha256-8emEyFqFtqDmFhY2ZSH1HdgoKgcrtF0VtQhHYrYvTA4=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+    python3
+  ];
+
+  propagatedBuildInputs = [
+    pango
+    glibmm_2_68
+    cairomm_1_16
+  ];
+
+  doCheck = true;
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "pangomm";
+      attrPath = "pangomm_2_48";
+      versionPolicy = "odd-unstable";
+    };
+  };
+
+  meta = {
+    description = "C++ interface to the Pango text rendering library";
+    longDescription = ''
+      Pango is a library for laying out and rendering of text, with an
+      emphasis on internationalization.  Pango can be used anywhere
+      that text layout is needed, though most of the work on Pango so
+      far has been done in the context of the GTK widget toolkit.
+      Pango forms the core of text and font handling for GTK.
+    '';
+    homepage = "https://www.pango.org/";
+    license = lib.licenses.lgpl21Plus;
+    teams = [ lib.teams.gnome ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/pangomm/2.48.nix b/pkgs/development/libraries/pangomm/2.48.nix
deleted file mode 100644
index 04c7c2d0cece..000000000000
--- a/pkgs/development/libraries/pangomm/2.48.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  pkg-config,
-  meson,
-  ninja,
-  python3,
-  pango,
-  glibmm_2_68,
-  cairomm_1_16,
-  gnome,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pangomm";
-  version = "2.56.2";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/pangomm/${lib.versions.majorMinor version}/pangomm-${version}.tar.xz";
-    hash = "sha256-8emEyFqFtqDmFhY2ZSH1HdgoKgcrtF0VtQhHYrYvTA4=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    ninja
-    python3
-  ];
-
-  propagatedBuildInputs = [
-    pango
-    glibmm_2_68
-    cairomm_1_16
-  ];
-
-  doCheck = true;
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "pangomm";
-      attrPath = "pangomm_2_48";
-      versionPolicy = "odd-unstable";
-    };
-  };
-
-  meta = {
-    description = "C++ interface to the Pango text rendering library";
-    longDescription = ''
-      Pango is a library for laying out and rendering of text, with an
-      emphasis on internationalization.  Pango can be used anywhere
-      that text layout is needed, though most of the work on Pango so
-      far has been done in the context of the GTK widget toolkit.
-      Pango forms the core of text and font handling for GTK.
-    '';
-    homepage = "https://www.pango.org/";
-    license = lib.licenses.lgpl21Plus;
-    teams = [ lib.teams.gnome ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/development/libraries/pangomm/default.nix b/pkgs/development/libraries/pangomm/default.nix
deleted file mode 100644
index f55035b0310c..000000000000
--- a/pkgs/development/libraries/pangomm/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  meson,
-  ninja,
-  python3,
-  pango,
-  glibmm,
-  cairomm_1_0,
-  gnome,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pangomm";
-  version = "2.46.4";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/pangomm/${lib.versions.majorMinor version}/pangomm-${version}.tar.xz";
-    sha256 = "sha256-uSAWZhUmQk3kuTd/FRL1l4H0H7FsnAJn1hM7oc1o2yI=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    ninja
-    python3
-  ];
-  propagatedBuildInputs = [
-    pango
-    glibmm
-    cairomm_1_0
-  ];
-
-  doCheck = true;
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "pangomm";
-      attrPath = "pangomm_1_4";
-      versionPolicy = "odd-unstable";
-      freeze = true;
-    };
-  };
-
-  meta = {
-    description = "C++ interface to the Pango text rendering library";
-    homepage = "https://www.pango.org/";
-    license = with lib.licenses; [
-      lgpl2
-      lgpl21
-    ];
-    maintainers = with lib.maintainers; [
-      raskin
-    ];
-    platforms = lib.platforms.unix;
-
-    longDescription = ''
-      Pango is a library for laying out and rendering of text, with an
-      emphasis on internationalization.  Pango can be used anywhere
-      that text layout is needed, though most of the work on Pango so
-      far has been done in the context of the GTK widget toolkit.
-      Pango forms the core of text and font handling for GTK.
-    '';
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8a4e6d60a009..5d116ede5630 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5764,8 +5764,7 @@ with pkgs;
   # Not moved to aliases while we decide if we should split the package again.
   atk = at-spi2-core;
 
-  pangomm_1_4 = callPackage ../development/libraries/pangomm { };
-  pangomm_2_48 = callPackage ../development/libraries/pangomm/2.48.nix { };
+  pangomm_1_4 = callPackage ../by-name/pa/pangomm_2_48/1.4.nix { };
 
   gtk2-x11 = gtk2.override {
     cairo = cairo.override { x11Support = true; };
