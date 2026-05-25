From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] okteta: migrate to by-name
Date: Mon, 25 May 2026 15:52:01 +0000
Message-ID: <524069.patch.83540a3c4ca8@nixpkgs.nixlore.dev>
In-Reply-To: <524069@nixpkgs.nixlore.dev>
References: <524069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524069/commits/83540a3c4ca8958727fcb95f4c9ab261e6c3a397
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/okteta/default.nix | 70 --------------------
 pkgs/by-name/ok/okteta/package.nix           | 61 +++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 61 insertions(+), 72 deletions(-)
 delete mode 100644 pkgs/applications/editors/okteta/default.nix
 create mode 100644 pkgs/by-name/ok/okteta/package.nix

diff --git a/pkgs/applications/editors/okteta/default.nix b/pkgs/applications/editors/okteta/default.nix
deleted file mode 100644
index 05336bb03039..000000000000
--- a/pkgs/applications/editors/okteta/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  cmake,
-  extra-cmake-modules,
-  wrapQtAppsHook,
-  shared-mime-info,
-  xz,
-  qttools,
-  karchive,
-  kcmutils,
-  kconfig,
-  kconfigwidgets,
-  kcrash,
-  knewstuff,
-  kparts,
-  qca,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "okteta";
-  version = "0.26.25-unstable-2026-04-28";
-
-  src = fetchFromGitLab {
-    domain = "invent.kde.org";
-    owner = "utilities";
-    repo = "okteta";
-    rev = "9ab055f50e7569c9a0bc401be4b5686dc1e61dcc";
-    hash = "sha256-1ih0kFS7opA5w1QyB7MQAOYFoSAUPKNM8fRi1G/mq2U=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    shared-mime-info
-    xz
-
-    qttools
-
-    karchive
-    kcmutils
-    kconfig
-    kconfigwidgets
-    kcrash
-    knewstuff
-    kparts
-    qca
-  ];
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  meta = {
-    license = lib.licenses.gpl2;
-    description = "Hex editor";
-    homepage = "https://apps.kde.org/okteta/";
-    maintainers = with lib.maintainers; [
-      peterhoeg
-      bkchr
-    ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/ok/okteta/package.nix b/pkgs/by-name/ok/okteta/package.nix
new file mode 100644
index 000000000000..2334c29eb9bd
--- /dev/null
+++ b/pkgs/by-name/ok/okteta/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+  shared-mime-info,
+  xz,
+  kdePackages,
+  qt6,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "okteta";
+  version = "0.26.25-unstable-2026-04-28";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "utilities";
+    repo = "okteta";
+    rev = "9ab055f50e7569c9a0bc401be4b5686dc1e61dcc";
+    hash = "sha256-1ih0kFS7opA5w1QyB7MQAOYFoSAUPKNM8fRi1G/mq2U=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.extra-cmake-modules
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    shared-mime-info
+    xz
+
+    qt6.qttools
+
+    kdePackages.karchive
+    kdePackages.kcmutils
+    kdePackages.kconfig
+    kdePackages.kconfigwidgets
+    kdePackages.kcrash
+    kdePackages.knewstuff
+    kdePackages.kparts
+    kdePackages.qca
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  meta = {
+    license = lib.licenses.gpl2;
+    description = "Hex editor";
+    homepage = "https://apps.kde.org/okteta/";
+    maintainers = with lib.maintainers; [
+      peterhoeg
+      bkchr
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2f9e52e654f5..06b16725a391 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9477,8 +9477,6 @@ with pkgs;
     ;
   k3s = k3s_1_35;
 
-  okteta = kdePackages.callPackage ../applications/editors/okteta { };
-
   klayout = qt6Packages.callPackage ../applications/misc/klayout { };
 
   kotatogram-desktop =
