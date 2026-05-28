From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsibreak: migrate to pkgs/by-name
Date: Thu, 28 May 2026 23:46:03 +0000
Message-ID: <525394.patch.a1933cce2bb2@nixpkgs.nixlore.dev>
In-Reply-To: <525394@nixpkgs.nixlore.dev>
References: <525394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525394/commits/a1933cce2bb25fe76c44e9aef1d0caaee5e8d264
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rsibreak/default.nix | 48 ---------------------
 pkgs/by-name/rs/rsibreak/package.nix        | 41 ++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 41 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/applications/misc/rsibreak/default.nix
 create mode 100644 pkgs/by-name/rs/rsibreak/package.nix

diff --git a/pkgs/applications/misc/rsibreak/default.nix b/pkgs/applications/misc/rsibreak/default.nix
deleted file mode 100644
index 8e8594c63520..000000000000
--- a/pkgs/applications/misc/rsibreak/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  fetchurl,
-  lib,
-  stdenv,
-  cmake,
-  extra-cmake-modules,
-  kdoctools,
-  wrapQtAppsHook,
-  knotifyconfig,
-  kidletime,
-  kwindowsystem,
-  kstatusnotifieritem,
-  ktextwidgets,
-  kcrash,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "rsibreak";
-  version = "0.13.0";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/rsibreak/${lib.versions.majorMinor version}/rsibreak-${version}.tar.xz";
-    hash = "sha256-arLOCcV9D+UXgwjqlfh9675VrpjPs3QkkireJZO60SA=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    kdoctools
-    wrapQtAppsHook
-  ];
-  propagatedBuildInputs = [
-    knotifyconfig
-    kidletime
-    kwindowsystem
-    kstatusnotifieritem
-    ktextwidgets
-    kcrash
-  ];
-
-  meta = {
-    description = "Takes care of your health and regularly breaks your work to avoid repetitive strain injury (RSI)";
-    mainProgram = "rsibreak";
-    license = lib.licenses.gpl2;
-    homepage = "https://www.kde.org/applications/utilities/rsibreak/";
-    maintainers = with lib.maintainers; [ vandenoever ];
-  };
-}
diff --git a/pkgs/by-name/rs/rsibreak/package.nix b/pkgs/by-name/rs/rsibreak/package.nix
new file mode 100644
index 000000000000..b3ded9c308e3
--- /dev/null
+++ b/pkgs/by-name/rs/rsibreak/package.nix
@@ -0,0 +1,41 @@
+{
+  fetchurl,
+  lib,
+  stdenv,
+  cmake,
+  kdePackages,
+  qt6,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "rsibreak";
+  version = "0.13.0";
+
+  src = fetchurl {
+    url = "mirror://kde/stable/rsibreak/${lib.versions.majorMinor version}/rsibreak-${version}.tar.xz";
+    hash = "sha256-arLOCcV9D+UXgwjqlfh9675VrpjPs3QkkireJZO60SA=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.extra-cmake-modules
+    kdePackages.kdoctools
+    qt6.wrapQtAppsHook
+  ];
+  propagatedBuildInputs = [
+    kdePackages.knotifyconfig
+    kdePackages.kidletime
+    kdePackages.kwindowsystem
+    kdePackages.kstatusnotifieritem
+    kdePackages.ktextwidgets
+    kdePackages.kcrash
+  ];
+
+  meta = {
+    description = "Takes care of your health and regularly breaks your work to avoid repetitive strain injury (RSI)";
+    mainProgram = "rsibreak";
+    license = lib.licenses.gpl2;
+    homepage = "https://www.kde.org/applications/utilities/rsibreak/";
+    maintainers = with lib.maintainers; [ vandenoever ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d0e11e21108..15c28d4c1461 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3154,8 +3154,6 @@ with pkgs;
     lua = lua5_4;
   };
 
-  rsibreak = kdePackages.callPackage ../applications/misc/rsibreak { };
-
   rubocop = rubyPackages.rubocop;
 
   ruby-lsp = rubyPackages.ruby-lsp;
