From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stacer: move to by-name
Date: Mon, 20 Oct 2025 21:57:32 +0000
Message-ID: <454007.patch.98ff0953e267@nixpkgs.nixlore.dev>
In-Reply-To: <454007@nixpkgs.nixlore.dev>
References: <454007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454007/commits/98ff0953e267e9b60d3d29711ccb4bfab8169d3d
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/st/stacer/package.nix   | 58 +++++++++++++++++++++++++++
 pkgs/tools/system/stacer/default.nix | 60 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 -
 3 files changed, 58 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/by-name/st/stacer/package.nix
 delete mode 100644 pkgs/tools/system/stacer/default.nix

diff --git a/pkgs/by-name/st/stacer/package.nix b/pkgs/by-name/st/stacer/package.nix
new file mode 100644
index 000000000000..e23b39eb2efa
--- /dev/null
+++ b/pkgs/by-name/st/stacer/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "stacer";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "oguzhaninan";
+    repo = "stacer";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ta9Kvpw/aVcrXvqclGyTKRiJ1J4CCMz3VUsZvOb/zWI=";
+  };
+
+  cmakeFlags = [
+    "-DCMAKE_POLICY_VERSION_MINIMUM=4.0"
+  ];
+
+  postPatch = ''
+    substituteInPlace stacer/Managers/app_manager.cpp \
+      --replace-fail 'qApp->applicationDirPath() + "/translations"' \
+                'QStandardPaths::locate(QStandardPaths::AppDataLocation, "translations", QStandardPaths::LocateDirectory)'
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    libsForQt5.qttools
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libsForQt5.qtcharts
+  ];
+
+  preConfigure = ''
+    lrelease stacer/stacer.pro
+  '';
+
+  postInstall = ''
+    install -Dm644 ../translations/*.qm -t $out/share/stacer/translations
+  '';
+
+  meta = {
+    description = "Linux System Optimizer and Monitoring";
+    homepage = "https://github.com/oguzhaninan/stacer";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ dit7ya ];
+    platforms = lib.platforms.linux;
+    mainProgram = "stacer";
+  };
+})
diff --git a/pkgs/tools/system/stacer/default.nix b/pkgs/tools/system/stacer/default.nix
deleted file mode 100644
index 39261ec34a87..000000000000
--- a/pkgs/tools/system/stacer/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  qttools,
-  wrapQtAppsHook,
-  qtcharts,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "stacer";
-  version = "1.1.0";
-
-  src = fetchFromGitHub {
-    owner = "oguzhaninan";
-    repo = "stacer";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-Ta9Kvpw/aVcrXvqclGyTKRiJ1J4CCMz3VUsZvOb/zWI=";
-  };
-
-  cmakeFlags = [
-    "-DCMAKE_POLICY_VERSION_MINIMUM=4.0"
-  ];
-
-  postPatch = ''
-    substituteInPlace stacer/Managers/app_manager.cpp \
-      --replace-fail 'qApp->applicationDirPath() + "/translations"' \
-                'QStandardPaths::locate(QStandardPaths::AppDataLocation, "translations", QStandardPaths::LocateDirectory)'
-  '';
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    cmake
-    qttools
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtcharts
-  ];
-
-  preConfigure = ''
-    lrelease stacer/stacer.pro
-  '';
-
-  postInstall = ''
-    install -Dm644 ../translations/*.qm -t $out/share/stacer/translations
-  '';
-
-  meta = {
-    description = "Linux System Optimizer and Monitoring";
-    homepage = "https://github.com/oguzhaninan/stacer";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ dit7ya ];
-    platforms = lib.platforms.linux;
-    mainProgram = "stacer";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 77425fcf52c9..9706db3ed428 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4046,8 +4046,6 @@ with pkgs;
     openssl = openssl.override { withZlib = true; };
   };
 
-  stacer = libsForQt5.callPackage ../tools/system/stacer { };
-
   staticjinja = with python3.pkgs; toPythonApplication staticjinja;
 
   stoken = callPackage ../tools/security/stoken (config.stoken or { });
