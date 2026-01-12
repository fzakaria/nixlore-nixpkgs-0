From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/32] glibmm{,_2_68}: move to pkgs/by-name
Date: Mon, 12 Jan 2026 16:31:49 +0000
Message-ID: <479415.patch.ce8540ed6b9f@nixpkgs.nixlore.dev>
In-Reply-To: <479415@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415/commits/ce8540ed6b9f4e8852e4a4de8f20787169b7e34f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/gl/glibmm/package.nix            | 60 +++++++++++++++++++
 pkgs/by-name/gl/glibmm_2_68/package.nix       | 59 ++++++++++++++++++
 pkgs/development/libraries/glibmm/2.68.nix    | 59 ------------------
 pkgs/development/libraries/glibmm/default.nix | 60 -------------------
 pkgs/top-level/all-packages.nix               |  4 --
 5 files changed, 119 insertions(+), 123 deletions(-)
 create mode 100644 pkgs/by-name/gl/glibmm/package.nix
 create mode 100644 pkgs/by-name/gl/glibmm_2_68/package.nix
 delete mode 100644 pkgs/development/libraries/glibmm/2.68.nix
 delete mode 100644 pkgs/development/libraries/glibmm/default.nix

diff --git a/pkgs/by-name/gl/glibmm/package.nix b/pkgs/by-name/gl/glibmm/package.nix
new file mode 100644
index 000000000000..4528a6ba4444
--- /dev/null
+++ b/pkgs/by-name/gl/glibmm/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gnum4,
+  glib,
+  libsigcxx,
+  gnome,
+  meson,
+  ninja,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "glibmm";
+  version = "2.66.8";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    hash = "sha256-ZPEdO5WiTiqNQWbs/1GHMPeezCciLvQfr3x+A0D8kyk=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    ninja
+    gnum4
+    glib # for glib-compile-schemas
+  ];
+  propagatedBuildInputs = [
+    glib
+    libsigcxx
+  ];
+
+  doCheck = false; # fails. one test needs the net, another /etc/fstab
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "glibmm";
+      versionPolicy = "odd-unstable";
+      freeze = true;
+    };
+  };
+
+  meta = {
+    description = "C++ interface to the GLib library";
+
+    homepage = "https://gtkmm.org/";
+
+    license = lib.licenses.lgpl2Plus;
+
+    maintainers = with lib.maintainers; [ raskin ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/gl/glibmm_2_68/package.nix b/pkgs/by-name/gl/glibmm_2_68/package.nix
new file mode 100644
index 000000000000..0e4215207ac0
--- /dev/null
+++ b/pkgs/by-name/gl/glibmm_2_68/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gnum4,
+  glib,
+  libsigcxx30,
+  gnome,
+  meson,
+  ninja,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "glibmm";
+  version = "2.86.0";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/glibmm/${lib.versions.majorMinor version}/glibmm-${version}.tar.xz";
+    hash = "sha256-OcDp9toEbWeTkHdO/bmtVkQ2I2c23C94JeYUstQIeCY=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    ninja
+    gnum4
+    glib # for glib-compile-schemas
+  ];
+
+  propagatedBuildInputs = [
+    glib
+    libsigcxx30
+  ];
+
+  doCheck = false; # fails. one test needs the net, another /etc/fstab
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "glibmm";
+      attrPath = "glibmm_2_68";
+      versionPolicy = "odd-unstable";
+    };
+  };
+
+  meta = {
+    description = "C++ interface to the GLib library";
+    homepage = "https://gtkmm.org/";
+    license = lib.licenses.lgpl2Plus;
+    maintainers = with lib.maintainers; [ raskin ];
+    teams = [ lib.teams.gnome ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/glibmm/2.68.nix b/pkgs/development/libraries/glibmm/2.68.nix
deleted file mode 100644
index 0e4215207ac0..000000000000
--- a/pkgs/development/libraries/glibmm/2.68.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gnum4,
-  glib,
-  libsigcxx30,
-  gnome,
-  meson,
-  ninja,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "glibmm";
-  version = "2.86.0";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/glibmm/${lib.versions.majorMinor version}/glibmm-${version}.tar.xz";
-    hash = "sha256-OcDp9toEbWeTkHdO/bmtVkQ2I2c23C94JeYUstQIeCY=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    pkg-config
-    ninja
-    gnum4
-    glib # for glib-compile-schemas
-  ];
-
-  propagatedBuildInputs = [
-    glib
-    libsigcxx30
-  ];
-
-  doCheck = false; # fails. one test needs the net, another /etc/fstab
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "glibmm";
-      attrPath = "glibmm_2_68";
-      versionPolicy = "odd-unstable";
-    };
-  };
-
-  meta = {
-    description = "C++ interface to the GLib library";
-    homepage = "https://gtkmm.org/";
-    license = lib.licenses.lgpl2Plus;
-    maintainers = with lib.maintainers; [ raskin ];
-    teams = [ lib.teams.gnome ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/development/libraries/glibmm/default.nix b/pkgs/development/libraries/glibmm/default.nix
deleted file mode 100644
index 4528a6ba4444..000000000000
--- a/pkgs/development/libraries/glibmm/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gnum4,
-  glib,
-  libsigcxx,
-  gnome,
-  meson,
-  ninja,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "glibmm";
-  version = "2.66.8";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    hash = "sha256-ZPEdO5WiTiqNQWbs/1GHMPeezCciLvQfr3x+A0D8kyk=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  nativeBuildInputs = [
-    meson
-    pkg-config
-    ninja
-    gnum4
-    glib # for glib-compile-schemas
-  ];
-  propagatedBuildInputs = [
-    glib
-    libsigcxx
-  ];
-
-  doCheck = false; # fails. one test needs the net, another /etc/fstab
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "glibmm";
-      versionPolicy = "odd-unstable";
-      freeze = true;
-    };
-  };
-
-  meta = {
-    description = "C++ interface to the GLib library";
-
-    homepage = "https://gtkmm.org/";
-
-    license = lib.licenses.lgpl2Plus;
-
-    maintainers = with lib.maintainers; [ raskin ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 99bc8fb952d8..8521c594c318 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6995,10 +6995,6 @@ with pkgs;
     }
   );
 
-  glibmm = callPackage ../development/libraries/glibmm { };
-
-  glibmm_2_68 = callPackage ../development/libraries/glibmm/2.68.nix { };
-
   glirc = haskell.lib.compose.justStaticExecutables haskellPackages.glirc;
 
   # Not moved to aliases while we decide if we should split the package again.
