From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/32] gtksourceviewmm{,4}: move to pkgs/by-name
Date: Sat, 17 Jan 2026 00:06:17 +0000
Message-ID: <480855.patch.7118858823a5@nixpkgs.nixlore.dev>
In-Reply-To: <480855@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855/commits/7118858823a54927aba80d45c8b60854e9b9cc86
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/gt/gtksourceviewmm/package.nix   | 43 +++++++++++++++++++
 pkgs/by-name/gt/gtksourceviewmm4/package.nix  | 43 +++++++++++++++++++
 .../libraries/gtksourceviewmm/4.x.nix         | 43 -------------------
 .../libraries/gtksourceviewmm/default.nix     | 43 -------------------
 pkgs/top-level/all-packages.nix               |  4 --
 5 files changed, 86 insertions(+), 90 deletions(-)
 create mode 100644 pkgs/by-name/gt/gtksourceviewmm/package.nix
 create mode 100644 pkgs/by-name/gt/gtksourceviewmm4/package.nix
 delete mode 100644 pkgs/development/libraries/gtksourceviewmm/4.x.nix
 delete mode 100644 pkgs/development/libraries/gtksourceviewmm/default.nix

diff --git a/pkgs/by-name/gt/gtksourceviewmm/package.nix b/pkgs/by-name/gt/gtksourceviewmm/package.nix
new file mode 100644
index 000000000000..811d3ce73b2e
--- /dev/null
+++ b/pkgs/by-name/gt/gtksourceviewmm/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gtkmm3,
+  glibmm,
+  gtksourceview3,
+  gnome,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gtksourceviewmm";
+  version = "3.21.3";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gtksourceviewmm/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    sha256 = "1danc9mp5mnb65j01qxkwj92z8jf1gns41wbgp17qh7050f0pc6v";
+  };
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "gtksourceviewmm";
+      versionPolicy = "none";
+      freeze = true;
+    };
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    glibmm
+    gtkmm3
+    gtksourceview3
+  ];
+
+  meta = {
+    platforms = lib.platforms.unix;
+    homepage = "https://gitlab.gnome.org/GNOME/gtksourceviewmm";
+    description = "C++ wrapper for gtksourceview";
+    license = lib.licenses.lgpl2;
+    maintainers = [ lib.maintainers.juliendehos ];
+  };
+}
diff --git a/pkgs/by-name/gt/gtksourceviewmm4/package.nix b/pkgs/by-name/gt/gtksourceviewmm4/package.nix
new file mode 100644
index 000000000000..b5bd13e99d6b
--- /dev/null
+++ b/pkgs/by-name/gt/gtksourceviewmm4/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gtkmm3,
+  glibmm,
+  gtksourceview4,
+  gnome,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gtksourceviewmm";
+  version = "3.91.1";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    sha256 = "088p2ch1b4fvzl9416nw3waj0pqgp31cd5zj4lx5hzzrq2afgapy";
+  };
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      attrPath = "gtksourceviewmm4";
+      packageName = "gtksourceviewmm";
+      versionPolicy = "none";
+    };
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  propagatedBuildInputs = [
+    glibmm
+    gtkmm3
+    gtksourceview4
+  ];
+
+  meta = {
+    platforms = lib.platforms.linux;
+    homepage = "https://gitlab.gnome.org/GNOME/gtksourceviewmm";
+    description = "C++ wrapper for gtksourceview";
+    license = lib.licenses.lgpl2;
+    teams = [ lib.teams.gnome ];
+  };
+}
diff --git a/pkgs/development/libraries/gtksourceviewmm/4.x.nix b/pkgs/development/libraries/gtksourceviewmm/4.x.nix
deleted file mode 100644
index b5bd13e99d6b..000000000000
--- a/pkgs/development/libraries/gtksourceviewmm/4.x.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gtkmm3,
-  glibmm,
-  gtksourceview4,
-  gnome,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gtksourceviewmm";
-  version = "3.91.1";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "088p2ch1b4fvzl9416nw3waj0pqgp31cd5zj4lx5hzzrq2afgapy";
-  };
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      attrPath = "gtksourceviewmm4";
-      packageName = "gtksourceviewmm";
-      versionPolicy = "none";
-    };
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  propagatedBuildInputs = [
-    glibmm
-    gtkmm3
-    gtksourceview4
-  ];
-
-  meta = {
-    platforms = lib.platforms.linux;
-    homepage = "https://gitlab.gnome.org/GNOME/gtksourceviewmm";
-    description = "C++ wrapper for gtksourceview";
-    license = lib.licenses.lgpl2;
-    teams = [ lib.teams.gnome ];
-  };
-}
diff --git a/pkgs/development/libraries/gtksourceviewmm/default.nix b/pkgs/development/libraries/gtksourceviewmm/default.nix
deleted file mode 100644
index 811d3ce73b2e..000000000000
--- a/pkgs/development/libraries/gtksourceviewmm/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gtkmm3,
-  glibmm,
-  gtksourceview3,
-  gnome,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gtksourceviewmm";
-  version = "3.21.3";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gtksourceviewmm/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "1danc9mp5mnb65j01qxkwj92z8jf1gns41wbgp17qh7050f0pc6v";
-  };
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gtksourceviewmm";
-      versionPolicy = "none";
-      freeze = true;
-    };
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    glibmm
-    gtkmm3
-    gtksourceview3
-  ];
-
-  meta = {
-    platforms = lib.platforms.unix;
-    homepage = "https://gitlab.gnome.org/GNOME/gtksourceviewmm";
-    description = "C++ wrapper for gtksourceview";
-    license = lib.licenses.lgpl2;
-    maintainers = [ lib.maintainers.juliendehos ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 13d56a398066..fbd8c72f28da 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7016,10 +7016,6 @@ with pkgs;
 
   gtksourceview5 = callPackage ../development/libraries/gtksourceview/5.x.nix { };
 
-  gtksourceviewmm = callPackage ../development/libraries/gtksourceviewmm { };
-
-  gtksourceviewmm4 = callPackage ../development/libraries/gtksourceviewmm/4.x.nix { };
-
   gtkspell2 = callPackage ../development/libraries/gtkspell { };
 
   gtkspell3 = callPackage ../development/libraries/gtkspell/3.nix { };
