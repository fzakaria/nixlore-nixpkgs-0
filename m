From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ktimetracker: migrate to by-name
Date: Tue, 05 Aug 2025 18:45:58 +0000
Message-ID: <431239.patch.409e80d2446a@nixpkgs.nixlore.dev>
In-Reply-To: <431239@nixpkgs.nixlore.dev>
References: <431239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431239/commits/409e80d2446aa57e888eeb5327c035819466c220
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ktimetracker: 5.0.1 -> 6.0.0
---
 .../office/ktimetracker/default.nix           | 61 -------------------
 pkgs/by-name/kt/ktimetracker/package.nix      | 56 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 56 insertions(+), 63 deletions(-)
 delete mode 100644 pkgs/applications/office/ktimetracker/default.nix
 create mode 100644 pkgs/by-name/kt/ktimetracker/package.nix

diff --git a/pkgs/applications/office/ktimetracker/default.nix b/pkgs/applications/office/ktimetracker/default.nix
deleted file mode 100644
index 50cd0de5142e..000000000000
--- a/pkgs/applications/office/ktimetracker/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  mkDerivation,
-  lib,
-  fetchurl,
-  cmake,
-  pkg-config,
-  extra-cmake-modules,
-  kconfig,
-  kconfigwidgets,
-  kdbusaddons,
-  kdoctools,
-  ki18n,
-  kidletime,
-  kjobwidgets,
-  kio,
-  knotifications,
-  kwindowsystem,
-  kxmlgui,
-  ktextwidgets,
-  kcalendarcore,
-}:
-
-mkDerivation rec {
-  pname = "ktimetracker";
-  version = "5.0.1";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/${pname}/${version}/src/${pname}-${version}.tar.xz";
-    sha256 = "0jp63fby052rapjjaz413b1wjz4qsgpxh82y2d75jzimch0n5s02";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    extra-cmake-modules
-  ];
-
-  buildInputs = [
-    kconfig
-    kconfigwidgets
-    kdbusaddons
-    kdoctools
-    ki18n
-    kidletime
-    kjobwidgets
-    kio
-    knotifications
-    kwindowsystem
-    kxmlgui
-    ktextwidgets
-    kcalendarcore
-  ];
-
-  meta = with lib; {
-    description = "Todo management and time tracking application";
-    mainProgram = "ktimetracker";
-    license = licenses.gpl2;
-    homepage = "https://userbase.kde.org/KTimeTracker";
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/by-name/kt/ktimetracker/package.nix b/pkgs/by-name/kt/ktimetracker/package.nix
new file mode 100644
index 000000000000..6e68df6a10b9
--- /dev/null
+++ b/pkgs/by-name/kt/ktimetracker/package.nix
@@ -0,0 +1,56 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  kdePackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ktimetracker";
+  version = "6.0.0";
+
+  src = fetchFromGitHub {
+    owner = "KDE";
+    repo = "ktimetracker";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SQjqNzmmt0AEQvGW4Vz5GldQcp7Q9rZvGG7mGugRwd8=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ]
+  ++ (with kdePackages; [
+    extra-cmake-modules
+    wrapQtAppsHook
+  ]);
+
+  buildInputs = with kdePackages; [
+    kconfig
+    kconfigwidgets
+    kdbusaddons
+    kdoctools
+    ki18n
+    kidletime
+    kjobwidgets
+    kio
+    knotifications
+    kwindowsystem
+    kxmlgui
+    ktextwidgets
+    kcalendarcore
+    qt5compat
+    kstatusnotifieritem
+    kcmutils
+  ];
+
+  meta = {
+    description = "Todo management and time tracking application";
+    mainProgram = "ktimetracker";
+    license = lib.licenses.gpl2;
+    homepage = "https://userbase.kde.org/KTimeTracker";
+    maintainers = with lib.maintainers; [ ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f64bfcdaa731..e105a7ab145f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12637,8 +12637,6 @@ with pkgs;
     callPackage ../applications/networking/instant-messengers/telegram/kotatogram-desktop
       { };
 
-  ktimetracker = libsForQt5.callPackage ../applications/office/ktimetracker { };
-
   kubeval = callPackage ../applications/networking/cluster/kubeval { };
 
   kubeval-schema = callPackage ../applications/networking/cluster/kubeval/schema.nix { };
