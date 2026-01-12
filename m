From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/32] atkmm{,_2_36}: move to pkgs/by-name
Date: Mon, 12 Jan 2026 16:31:20 +0000
Message-ID: <479415.patch.947ef6660f3b@nixpkgs.nixlore.dev>
In-Reply-To: <479415@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415/commits/947ef6660f3bd7ebe0291b921dd4657886c5a14e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/at/atkmm/package.nix            | 56 ++++++++++++++++++++
 pkgs/by-name/at/atkmm_2_36/package.nix       | 56 ++++++++++++++++++++
 pkgs/development/libraries/atkmm/2.36.nix    | 56 --------------------
 pkgs/development/libraries/atkmm/default.nix | 56 --------------------
 pkgs/top-level/all-packages.nix              |  4 --
 5 files changed, 112 insertions(+), 116 deletions(-)
 create mode 100644 pkgs/by-name/at/atkmm/package.nix
 create mode 100644 pkgs/by-name/at/atkmm_2_36/package.nix
 delete mode 100644 pkgs/development/libraries/atkmm/2.36.nix
 delete mode 100644 pkgs/development/libraries/atkmm/default.nix

diff --git a/pkgs/by-name/at/atkmm/package.nix b/pkgs/by-name/at/atkmm/package.nix
new file mode 100644
index 000000000000..336c885f2637
--- /dev/null
+++ b/pkgs/by-name/at/atkmm/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  atk,
+  glibmm,
+  pkg-config,
+  gnome,
+  meson,
+  ninja,
+  python3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "atkmm";
+  version = "2.28.4";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/atkmm/${lib.versions.majorMinor version}/atkmm-${version}.tar.xz";
+    sha256 = "sha256-ChQqgSj4PAAe+4AU7kY+mnZgVO+EaGr5UxNeBNKP2rM=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  propagatedBuildInputs = [
+    atk
+    glibmm
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    python3
+    ninja
+  ];
+
+  doCheck = true;
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "atkmm";
+      versionPolicy = "odd-unstable";
+      freeze = true;
+    };
+  };
+
+  meta = {
+    description = "C++ wrappers for ATK accessibility toolkit";
+    license = lib.licenses.lgpl21Plus;
+    homepage = "https://gtkmm.org";
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/at/atkmm_2_36/package.nix b/pkgs/by-name/at/atkmm_2_36/package.nix
new file mode 100644
index 000000000000..e6bdd135d324
--- /dev/null
+++ b/pkgs/by-name/at/atkmm_2_36/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  atk,
+  glibmm_2_68,
+  pkg-config,
+  gnome,
+  meson,
+  ninja,
+  python3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "atkmm";
+  version = "2.36.3";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/atkmm/${lib.versions.majorMinor version}/atkmm-${version}.tar.xz";
+    sha256 = "sha256-bsJk6qDE3grbcgLGABcL3pp/vk1Ga/vpQOr3+qpsWXQ=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  propagatedBuildInputs = [
+    atk
+    glibmm_2_68
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+    python3
+  ];
+
+  doCheck = true;
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      attrPath = "atkmm_2_36";
+      packageName = "atkmm";
+      versionPolicy = "odd-unstable";
+    };
+  };
+
+  meta = {
+    description = "C++ wrappers for ATK accessibility toolkit";
+    license = lib.licenses.lgpl21Plus;
+    homepage = "https://gtkmm.org";
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/atkmm/2.36.nix b/pkgs/development/libraries/atkmm/2.36.nix
deleted file mode 100644
index e6bdd135d324..000000000000
--- a/pkgs/development/libraries/atkmm/2.36.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  atk,
-  glibmm_2_68,
-  pkg-config,
-  gnome,
-  meson,
-  ninja,
-  python3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "atkmm";
-  version = "2.36.3";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/atkmm/${lib.versions.majorMinor version}/atkmm-${version}.tar.xz";
-    sha256 = "sha256-bsJk6qDE3grbcgLGABcL3pp/vk1Ga/vpQOr3+qpsWXQ=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  propagatedBuildInputs = [
-    atk
-    glibmm_2_68
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    ninja
-    python3
-  ];
-
-  doCheck = true;
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      attrPath = "atkmm_2_36";
-      packageName = "atkmm";
-      versionPolicy = "odd-unstable";
-    };
-  };
-
-  meta = {
-    description = "C++ wrappers for ATK accessibility toolkit";
-    license = lib.licenses.lgpl21Plus;
-    homepage = "https://gtkmm.org";
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/development/libraries/atkmm/default.nix b/pkgs/development/libraries/atkmm/default.nix
deleted file mode 100644
index 336c885f2637..000000000000
--- a/pkgs/development/libraries/atkmm/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  atk,
-  glibmm,
-  pkg-config,
-  gnome,
-  meson,
-  ninja,
-  python3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "atkmm";
-  version = "2.28.4";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/atkmm/${lib.versions.majorMinor version}/atkmm-${version}.tar.xz";
-    sha256 = "sha256-ChQqgSj4PAAe+4AU7kY+mnZgVO+EaGr5UxNeBNKP2rM=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  propagatedBuildInputs = [
-    atk
-    glibmm
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    python3
-    ninja
-  ];
-
-  doCheck = true;
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "atkmm";
-      versionPolicy = "odd-unstable";
-      freeze = true;
-    };
-  };
-
-  meta = {
-    description = "C++ wrappers for ATK accessibility toolkit";
-    license = lib.licenses.lgpl21Plus;
-    homepage = "https://gtkmm.org";
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f0fb85e97afb..e8950f965911 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7089,10 +7089,6 @@ with pkgs;
   # Not moved to aliases while we decide if we should split the package again.
   atk = at-spi2-core;
 
-  atkmm = callPackage ../development/libraries/atkmm { };
-
-  atkmm_2_36 = callPackage ../development/libraries/atkmm/2.36.nix { };
-
   cairomm = callPackage ../development/libraries/cairomm { };
 
   cairomm_1_16 = callPackage ../development/libraries/cairomm/1.16.nix { };
