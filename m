From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/32] cairomm{,_1_16}: move to pkgs/by-name
Date: Mon, 12 Jan 2026 16:31:24 +0000
Message-ID: <479415.patch.944e6f4b2b70@nixpkgs.nixlore.dev>
In-Reply-To: <479415@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415/commits/944e6f4b2b705b135ea5a1759f70ea587693c2b7
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ca/cairomm/package.nix           | 59 ++++++++++++++++++
 pkgs/by-name/ca/cairomm_1_16/package.nix      | 61 +++++++++++++++++++
 pkgs/development/libraries/cairomm/1.16.nix   | 61 -------------------
 .../development/libraries/cairomm/default.nix | 59 ------------------
 pkgs/top-level/all-packages.nix               |  4 --
 5 files changed, 120 insertions(+), 124 deletions(-)
 create mode 100644 pkgs/by-name/ca/cairomm/package.nix
 create mode 100644 pkgs/by-name/ca/cairomm_1_16/package.nix
 delete mode 100644 pkgs/development/libraries/cairomm/1.16.nix
 delete mode 100644 pkgs/development/libraries/cairomm/default.nix

diff --git a/pkgs/by-name/ca/cairomm/package.nix b/pkgs/by-name/ca/cairomm/package.nix
new file mode 100644
index 000000000000..8c761ef204f9
--- /dev/null
+++ b/pkgs/by-name/ca/cairomm/package.nix
@@ -0,0 +1,59 @@
+{
+  fetchurl,
+  stdenv,
+  lib,
+  pkg-config,
+  boost,
+  cairo,
+  fontconfig,
+  libsigcxx,
+  meson,
+  ninja,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "cairomm";
+  version = "1.14.5";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchurl {
+    url = "https://www.cairographics.org/releases/cairomm-${version}.tar.xz";
+    sha256 = "cBNiA1QMiE6Jzhye37Y2m5lTk39s1ZbZfHjJdYpdSNs=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    boost # for tests
+    fontconfig
+  ];
+
+  propagatedBuildInputs = [
+    cairo
+    libsigcxx
+  ];
+
+  mesonFlags = [
+    "-Dbuild-tests=true"
+  ];
+
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  meta = {
+    description = "C++ bindings for the Cairo vector graphics library";
+    homepage = "https://www.cairographics.org/";
+    license = with lib.licenses; [
+      lgpl2Plus
+      mpl10
+    ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/ca/cairomm_1_16/package.nix b/pkgs/by-name/ca/cairomm_1_16/package.nix
new file mode 100644
index 000000000000..263f2bf3b5e5
--- /dev/null
+++ b/pkgs/by-name/ca/cairomm_1_16/package.nix
@@ -0,0 +1,61 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  boost,
+  meson,
+  ninja,
+  pkg-config,
+  cairo,
+  fontconfig,
+  libsigcxx30,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "cairomm";
+  version = "1.18.0";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchurl {
+    url = "https://www.cairographics.org/releases/cairomm-${version}.tar.xz";
+    sha256 = "uBJVOU4+qOiqiHJ20ir6iYX8ja72BpLrJAfSMEnwPPs=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    boost # for tests
+    fontconfig
+  ];
+
+  propagatedBuildInputs = [
+    cairo
+    libsigcxx30
+  ];
+
+  mesonFlags = [
+    "-Dbuild-tests=true"
+  ];
+
+  # Tests fail on Darwin, possibly because of sandboxing.
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  meta = {
+    description = "C++ bindings for the Cairo vector graphics library";
+    homepage = "https://www.cairographics.org/";
+    license = with lib.licenses; [
+      lgpl2Plus
+      mpl10
+    ];
+    teams = [ lib.teams.gnome ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/cairomm/1.16.nix b/pkgs/development/libraries/cairomm/1.16.nix
deleted file mode 100644
index 263f2bf3b5e5..000000000000
--- a/pkgs/development/libraries/cairomm/1.16.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  boost,
-  meson,
-  ninja,
-  pkg-config,
-  cairo,
-  fontconfig,
-  libsigcxx30,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "cairomm";
-  version = "1.18.0";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchurl {
-    url = "https://www.cairographics.org/releases/cairomm-${version}.tar.xz";
-    sha256 = "uBJVOU4+qOiqiHJ20ir6iYX8ja72BpLrJAfSMEnwPPs=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    boost # for tests
-    fontconfig
-  ];
-
-  propagatedBuildInputs = [
-    cairo
-    libsigcxx30
-  ];
-
-  mesonFlags = [
-    "-Dbuild-tests=true"
-  ];
-
-  # Tests fail on Darwin, possibly because of sandboxing.
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  meta = {
-    description = "C++ bindings for the Cairo vector graphics library";
-    homepage = "https://www.cairographics.org/";
-    license = with lib.licenses; [
-      lgpl2Plus
-      mpl10
-    ];
-    teams = [ lib.teams.gnome ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/development/libraries/cairomm/default.nix b/pkgs/development/libraries/cairomm/default.nix
deleted file mode 100644
index 8c761ef204f9..000000000000
--- a/pkgs/development/libraries/cairomm/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  fetchurl,
-  stdenv,
-  lib,
-  pkg-config,
-  boost,
-  cairo,
-  fontconfig,
-  libsigcxx,
-  meson,
-  ninja,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "cairomm";
-  version = "1.14.5";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchurl {
-    url = "https://www.cairographics.org/releases/cairomm-${version}.tar.xz";
-    sha256 = "cBNiA1QMiE6Jzhye37Y2m5lTk39s1ZbZfHjJdYpdSNs=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    boost # for tests
-    fontconfig
-  ];
-
-  propagatedBuildInputs = [
-    cairo
-    libsigcxx
-  ];
-
-  mesonFlags = [
-    "-Dbuild-tests=true"
-  ];
-
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  meta = {
-    description = "C++ bindings for the Cairo vector graphics library";
-    homepage = "https://www.cairographics.org/";
-    license = with lib.licenses; [
-      lgpl2Plus
-      mpl10
-    ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 935f81d2f5e0..6ec6d5412716 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7081,10 +7081,6 @@ with pkgs;
   # Not moved to aliases while we decide if we should split the package again.
   atk = at-spi2-core;
 
-  cairomm = callPackage ../development/libraries/cairomm { };
-
-  cairomm_1_16 = callPackage ../development/libraries/cairomm/1.16.nix { };
-
   pangomm = callPackage ../development/libraries/pangomm { };
 
   pangomm_2_48 = callPackage ../development/libraries/pangomm/2.48.nix { };
