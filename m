From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] xca: move to by-name
Date: Sat, 31 Jan 2026 21:26:41 +0000
Message-ID: <485734.patch.294a225c25a1@nixpkgs.nixlore.dev>
In-Reply-To: <485734@nixpkgs.nixlore.dev>
References: <485734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485734/commits/294a225c25a1210143d4d6181b45df1c6589e7bd
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xca/default.nix | 61 --------------------------
 pkgs/by-name/xc/xca/package.nix        | 59 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 -
 3 files changed, 59 insertions(+), 63 deletions(-)
 delete mode 100644 pkgs/applications/misc/xca/default.nix
 create mode 100644 pkgs/by-name/xc/xca/package.nix

diff --git a/pkgs/applications/misc/xca/default.nix b/pkgs/applications/misc/xca/default.nix
deleted file mode 100644
index 5c01961ab18b..000000000000
--- a/pkgs/applications/misc/xca/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  wrapQtAppsHook,
-  cmake,
-  pkg-config,
-  openssl,
-  qtbase,
-  qttools,
-  sphinx,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xca";
-  version = "2.9.0";
-
-  src = fetchFromGitHub {
-    owner = "chris2511";
-    repo = "xca";
-    rev = "RELEASE.${finalAttrs.version}";
-    hash = "sha256-28K6luMuYcDuNKd/aQG9HX9VN5YkKArl/GQn5spQ+Sg=";
-  };
-
-  buildInputs = [
-    openssl
-    qtbase
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    qttools
-    sphinx
-    wrapQtAppsHook
-  ];
-
-  # Needed for qcollectiongenerator (see https://github.com/NixOS/nixpkgs/pull/92710)
-  QT_PLUGIN_PATH = "${qtbase}/${qtbase.qtPluginPrefix}";
-
-  enableParallelBuilding = true;
-
-  dontWrapQtApps = stdenv.hostPlatform.isDarwin;
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p "$out/Applications"
-    mv "$out/xca.app" "$out/Applications/xca.app"
-  '';
-
-  meta = {
-    description = "X509 certificate generation tool, handling RSA, DSA and EC keys, certificate signing requests (PKCS#10) and CRLs";
-    mainProgram = "xca";
-    homepage = "https://hohnstaedt.de/xca/";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      offline
-      peterhoeg
-    ];
-    inherit (qtbase.meta) platforms;
-  };
-})
diff --git a/pkgs/by-name/xc/xca/package.nix b/pkgs/by-name/xc/xca/package.nix
new file mode 100644
index 000000000000..1a80b02a34fd
--- /dev/null
+++ b/pkgs/by-name/xc/xca/package.nix
@@ -0,0 +1,59 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  openssl,
+  qt6,
+  sphinx,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xca";
+  version = "2.9.0";
+
+  src = fetchFromGitHub {
+    owner = "chris2511";
+    repo = "xca";
+    rev = "RELEASE.${finalAttrs.version}";
+    hash = "sha256-28K6luMuYcDuNKd/aQG9HX9VN5YkKArl/GQn5spQ+Sg=";
+  };
+
+  buildInputs = [
+    openssl
+    qt6.qtbase
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt6.qttools
+    sphinx
+    qt6.wrapQtAppsHook
+  ];
+
+  # Needed for qcollectiongenerator (see https://github.com/NixOS/nixpkgs/pull/92710)
+  QT_PLUGIN_PATH = "${qt6.qtbase}/${qt6.qtbase.qtPluginPrefix}";
+
+  enableParallelBuilding = true;
+
+  dontWrapQtApps = stdenv.hostPlatform.isDarwin;
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p "$out/Applications"
+    mv "$out/xca.app" "$out/Applications/xca.app"
+  '';
+
+  meta = {
+    description = "X509 certificate generation tool, handling RSA, DSA and EC keys, certificate signing requests (PKCS#10) and CRLs";
+    mainProgram = "xca";
+    homepage = "https://hohnstaedt.de/xca/";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      offline
+      peterhoeg
+    ];
+    inherit (qt6.qtbase.meta) platforms;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b2ba126c9ce6..c6c4e1832711 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11420,8 +11420,6 @@ with pkgs;
     gbmSupport = true;
   };
 
-  xca = qt6Packages.callPackage ../applications/misc/xca { };
-
   xdg-desktop-portal = callPackage ../development/libraries/xdg-desktop-portal { };
 
   xdg-desktop-portal-hyprland =
