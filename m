From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] kdiskmark: migrate to by-name, move out of top-level
Date: Sat, 04 Oct 2025 16:24:56 +0000
Message-ID: <448571.patch.226c340d7edd@nixpkgs.nixlore.dev>
In-Reply-To: <448571@nixpkgs.nixlore.dev>
References: <448571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448571/commits/226c340d7edd983cfbf138c999968a2f75d74c2d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kd/kdiskmark/package.nix        | 58 ++++++++++++++++++
 pkgs/tools/filesystems/kdiskmark/default.nix | 62 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 58 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/by-name/kd/kdiskmark/package.nix
 delete mode 100644 pkgs/tools/filesystems/kdiskmark/default.nix

diff --git a/pkgs/by-name/kd/kdiskmark/package.nix b/pkgs/by-name/kd/kdiskmark/package.nix
new file mode 100644
index 000000000000..70aab77d7243
--- /dev/null
+++ b/pkgs/by-name/kd/kdiskmark/package.nix
@@ -0,0 +1,58 @@
+{
+  stdenv,
+  lib,
+  fio,
+  cmake,
+  fetchFromGitHub,
+  kdePackages,
+}:
+stdenv.mkDerivation rec {
+  pname = "kdiskmark";
+  version = "3.2.0";
+
+  src = fetchFromGitHub {
+    owner = "jonmagon";
+    repo = "kdiskmark";
+    rev = version;
+    hash = "sha256-b42PNUrG10RyGct6dPtdT89oO222tEovkSPoRcROfaQ=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = with kdePackages; [
+    cmake
+    extra-cmake-modules
+    wrapQtAppsHook
+  ];
+
+  buildInputs = with kdePackages; [
+    qtbase
+    qttools
+    polkit-qt-1
+  ];
+
+  preConfigure = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \$\{POLKITQT-1_POLICY_FILES_INSTALL_DIR\} $out/share/polkit-1/actions
+  '';
+
+  qtWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ fio ])
+  ];
+
+  meta = with lib; {
+    description = "HDD and SSD benchmark tool with a friendly graphical user interface";
+    longDescription = ''
+      If kdiskmark is not run as root it can rely on polkit to get the necessary
+      privileges. In this case you must install it with `environment.systemPackages`
+      on NixOS, nix-env will not work.
+    '';
+    homepage = "https://github.com/JonMagon/KDiskMark";
+    maintainers = [ maintainers.symphorien ];
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    mainProgram = "kdiskmark";
+  };
+}
diff --git a/pkgs/tools/filesystems/kdiskmark/default.nix b/pkgs/tools/filesystems/kdiskmark/default.nix
deleted file mode 100644
index c401567ed9b4..000000000000
--- a/pkgs/tools/filesystems/kdiskmark/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  stdenv,
-  lib,
-  wrapQtAppsHook,
-  qtbase,
-  qttools,
-  fio,
-  cmake,
-  polkit-qt-1,
-  extra-cmake-modules,
-  fetchFromGitHub,
-}:
-stdenv.mkDerivation rec {
-  pname = "kdiskmark";
-  version = "3.2.0";
-
-  src = fetchFromGitHub {
-    owner = "jonmagon";
-    repo = "kdiskmark";
-    rev = version;
-    hash = "sha256-b42PNUrG10RyGct6dPtdT89oO222tEovkSPoRcROfaQ=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-    qttools
-    polkit-qt-1
-  ];
-
-  preConfigure = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail \$\{POLKITQT-1_POLICY_FILES_INSTALL_DIR\} $out/share/polkit-1/actions
-  '';
-
-  qtWrapperArgs = [
-    "--prefix"
-    "PATH"
-    ":"
-    (lib.makeBinPath [ fio ])
-  ];
-
-  meta = with lib; {
-    description = "HDD and SSD benchmark tool with a friendly graphical user interface";
-    longDescription = ''
-      If kdiskmark is not run as root it can rely on polkit to get the necessary
-      privileges. In this case you must install it with `environment.systemPackages`
-      on NixOS, nix-env will not work.
-    '';
-    homepage = "https://github.com/JonMagon/KDiskMark";
-    maintainers = [ maintainers.symphorien ];
-    license = licenses.gpl3Only;
-    platforms = platforms.linux;
-    mainProgram = "kdiskmark";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6edf05ed98b4..e9613d2de991 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3235,8 +3235,6 @@ with pkgs;
 
   kaffeine = libsForQt5.callPackage ../applications/video/kaffeine { };
 
-  kdiskmark = kdePackages.callPackage ../tools/filesystems/kdiskmark { };
-
   keepkey-agent = with python3Packages; toPythonApplication keepkey-agent;
 
   keybase = callPackage ../tools/security/keybase { };
