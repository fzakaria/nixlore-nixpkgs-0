From: "rageblob" <39024407+rageblob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] move klassy package to pkgs/by-name/kl
Date: Sun, 20 Jul 2025 13:26:11 +0000
Message-ID: <426928.patch.65a82a87830f@nixpkgs.nixlore.dev>
In-Reply-To: <426928@nixpkgs.nixlore.dev>
References: <426928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426928/commits/65a82a87830f6bcb1e8cb213517f576cf5c861b4
X-GitHub-Login: rageblob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/klassy/package.nix | 57 ++++++++++++++++++++++++++++++
 pkgs/kde/plasma/klassy/package.nix | 57 ------------------------------
 2 files changed, 57 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/kl/klassy/package.nix
 delete mode 100644 pkgs/kde/plasma/klassy/package.nix

diff --git a/pkgs/by-name/kl/klassy/package.nix b/pkgs/by-name/kl/klassy/package.nix
new file mode 100644
index 000000000000..86626e0203e5
--- /dev/null
+++ b/pkgs/by-name/kl/klassy/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  kdePackages,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "klassy";
+  version = "6.4.breeze6.4.0";
+
+  src = fetchFromGitHub {
+    owner = "paulmcauley";
+    repo = pname;
+    rev = version;
+    sha256 = "0hrr8kg988qzpk8mccc8kk9lah9b89wx0h47s1981wvb9bci5dpr";
+  };
+
+  cmakeFlags = [
+    "-DBUILD_TESTING=OFF"
+    "-DBUILD_QT5=OFF"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.extra-cmake-modules
+    kdePackages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    kdePackages.kdecoration
+    kdePackages.kcoreaddons
+    kdePackages.kguiaddons
+    kdePackages.kconfigwidgets
+    kdePackages.kiconthemes
+    kdePackages.kwayland
+    kdePackages.kwindowsystem
+    kdePackages.kirigami
+    kdePackages.frameworkintegration
+    kdePackages.kcmutils
+    kdePackages.qtsvg
+  ];
+
+  meta = {
+    description = "A highly customizable binary Window Decoration and Application Style plugin for recent versions of the KDE Plasma desktop";
+    homepage = "https://github.com/paulmcauley/klassy";
+    license = [
+      lib.licenses.gpl2Only
+      lib.licenses.gpl2Plus
+      lib.licenses.gpl3Only
+      lib.licenses.bsd3
+      lib.licenses.mit
+    ];
+  };
+}
+
diff --git a/pkgs/kde/plasma/klassy/package.nix b/pkgs/kde/plasma/klassy/package.nix
deleted file mode 100644
index 86626e0203e5..000000000000
--- a/pkgs/kde/plasma/klassy/package.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  kdePackages,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "klassy";
-  version = "6.4.breeze6.4.0";
-
-  src = fetchFromGitHub {
-    owner = "paulmcauley";
-    repo = pname;
-    rev = version;
-    sha256 = "0hrr8kg988qzpk8mccc8kk9lah9b89wx0h47s1981wvb9bci5dpr";
-  };
-
-  cmakeFlags = [
-    "-DBUILD_TESTING=OFF"
-    "-DBUILD_QT5=OFF"
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    kdePackages.extra-cmake-modules
-    kdePackages.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    kdePackages.kdecoration
-    kdePackages.kcoreaddons
-    kdePackages.kguiaddons
-    kdePackages.kconfigwidgets
-    kdePackages.kiconthemes
-    kdePackages.kwayland
-    kdePackages.kwindowsystem
-    kdePackages.kirigami
-    kdePackages.frameworkintegration
-    kdePackages.kcmutils
-    kdePackages.qtsvg
-  ];
-
-  meta = {
-    description = "A highly customizable binary Window Decoration and Application Style plugin for recent versions of the KDE Plasma desktop";
-    homepage = "https://github.com/paulmcauley/klassy";
-    license = [
-      lib.licenses.gpl2Only
-      lib.licenses.gpl2Plus
-      lib.licenses.gpl3Only
-      lib.licenses.bsd3
-      lib.licenses.mit
-    ];
-  };
-}
-
