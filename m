From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] elf-dissector: move to by-name
Date: Wed, 03 Dec 2025 20:44:27 +0000
Message-ID: <467594.patch.d317179f4a83@nixpkgs.nixlore.dev>
In-Reply-To: <467594@nixpkgs.nixlore.dev>
References: <467594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467594/commits/d317179f4a8313b9ed6e2d40c7890da845bf3238
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/elf-dissector/default.nix            | 52 -------------------
 pkgs/by-name/el/elf-dissector/package.nix     | 50 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 50 insertions(+), 54 deletions(-)
 delete mode 100644 pkgs/applications/misc/elf-dissector/default.nix
 create mode 100644 pkgs/by-name/el/elf-dissector/package.nix

diff --git a/pkgs/applications/misc/elf-dissector/default.nix b/pkgs/applications/misc/elf-dissector/default.nix
deleted file mode 100644
index 1ad9d4a61612..000000000000
--- a/pkgs/applications/misc/elf-dissector/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  cmake,
-  elfutils,
-  extra-cmake-modules,
-  kitemmodels,
-  libiberty,
-  libdwarf,
-  libopcodes,
-  wrapQtAppsHook,
-  qt6,
-}:
-
-stdenv.mkDerivation {
-  pname = "elf-dissector";
-  version = "0.0.1-unstable-2025-11-05";
-
-  src = fetchFromGitLab {
-    domain = "invent.kde.org";
-    owner = "sdk";
-    repo = "elf-dissector";
-    rev = "37aa18d16e0f1a4fca5a276473ae37b2b93f623d";
-    hash = "sha256-O9b6lgJt5SwTwIEohkYpwWxnN0R0w7oEZGrDgj3aGOs=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qt6.qtbase
-    qt6.qttools
-    kitemmodels
-    libiberty
-    elfutils
-    libopcodes
-    libdwarf
-  ];
-
-  meta = {
-    homepage = "https://invent.kde.org/sdk/elf-dissector";
-    description = "Tools for inspecting, analyzing and optimizing ELF files";
-    license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [
-      philiptaron
-    ];
-  };
-}
diff --git a/pkgs/by-name/el/elf-dissector/package.nix b/pkgs/by-name/el/elf-dissector/package.nix
new file mode 100644
index 000000000000..47344f04e180
--- /dev/null
+++ b/pkgs/by-name/el/elf-dissector/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+  elfutils,
+  kdePackages,
+  libiberty,
+  libdwarf,
+  libopcodes,
+  qt6,
+  qt6Packages,
+}:
+
+stdenv.mkDerivation {
+  pname = "elf-dissector";
+  version = "0.0.1-unstable-2025-11-05";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "sdk";
+    repo = "elf-dissector";
+    rev = "37aa18d16e0f1a4fca5a276473ae37b2b93f623d";
+    hash = "sha256-O9b6lgJt5SwTwIEohkYpwWxnN0R0w7oEZGrDgj3aGOs=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.extra-cmake-modules
+    qt6Packages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qttools
+    libiberty
+    elfutils
+    libopcodes
+    libdwarf
+  ];
+
+  meta = {
+    homepage = "https://invent.kde.org/sdk/elf-dissector";
+    description = "Tools for inspecting, analyzing and optimizing ELF files";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [
+      philiptaron
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cf01a17bf465..f5516ab3cc09 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10585,8 +10585,6 @@ with pkgs;
 
   electrum-ltc = libsForQt5.callPackage ../applications/misc/electrum/ltc.nix { };
 
-  elf-dissector = kdePackages.callPackage ../applications/misc/elf-dissector { };
-
   inherit (recurseIntoAttrs (callPackage ../applications/editors/emacs { }))
     emacs30
     emacs30-gtk3
