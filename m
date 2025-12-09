From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] cmst: migrate to pkgs/by-name
Date: Tue, 09 Dec 2025 03:32:46 +0000
Message-ID: <469165.patch.35804aeee3ca@nixpkgs.nixlore.dev>
In-Reply-To: <469165@nixpkgs.nixlore.dev>
References: <469165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469165/commits/35804aeee3ca398919fe33e5bc981750b23b5242
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmst/package.nix       | 49 +++++++++++++++++++++++++
 pkgs/tools/networking/cmst/default.nix | 50 --------------------------
 pkgs/top-level/all-packages.nix        |  2 --
 3 files changed, 49 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/cm/cmst/package.nix
 delete mode 100644 pkgs/tools/networking/cmst/default.nix

diff --git a/pkgs/by-name/cm/cmst/package.nix b/pkgs/by-name/cm/cmst/package.nix
new file mode 100644
index 000000000000..a6cfdf31b42a
--- /dev/null
+++ b/pkgs/by-name/cm/cmst/package.nix
@@ -0,0 +1,49 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  libsForQt5,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "cmst";
+  version = "2023.03.14";
+
+  src = fetchFromGitHub {
+    repo = "cmst";
+    owner = "andrew-bibb";
+    rev = "${pname}-${version}";
+    sha256 = "sha256-yTqPxywPbtxTy1PPG+Mq64u8MrB27fEdmt1B0pn0BVk=";
+  };
+
+  nativeBuildInputs = [
+    libsForQt5.qmake
+    libsForQt5.qttools
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [ libsForQt5.qtbase ];
+
+  postPatch = ''
+    for f in $(find . -name \*.cpp -o -name \*.pri -o -name \*.pro); do
+      substituteInPlace $f --replace /etc $out/etc --replace /usr $out
+    done
+  '';
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "${pname}-";
+  };
+
+  meta = with lib; {
+    description = "QT GUI for Connman with system tray icon";
+    mainProgram = "cmst";
+    homepage = "https://github.com/andrew-bibb/cmst";
+    maintainers = with maintainers; [
+      matejc
+      romildo
+    ];
+    platforms = platforms.linux;
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/tools/networking/cmst/default.nix b/pkgs/tools/networking/cmst/default.nix
deleted file mode 100644
index 54189d208331..000000000000
--- a/pkgs/tools/networking/cmst/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  mkDerivation,
-  lib,
-  fetchFromGitHub,
-  qmake,
-  qtbase,
-  qttools,
-  gitUpdater,
-}:
-
-mkDerivation rec {
-  pname = "cmst";
-  version = "2023.03.14";
-
-  src = fetchFromGitHub {
-    repo = "cmst";
-    owner = "andrew-bibb";
-    rev = "${pname}-${version}";
-    sha256 = "sha256-yTqPxywPbtxTy1PPG+Mq64u8MrB27fEdmt1B0pn0BVk=";
-  };
-
-  nativeBuildInputs = [
-    qmake
-    qttools
-  ];
-
-  buildInputs = [ qtbase ];
-
-  postPatch = ''
-    for f in $(find . -name \*.cpp -o -name \*.pri -o -name \*.pro); do
-      substituteInPlace $f --replace /etc $out/etc --replace /usr $out
-    done
-  '';
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "${pname}-";
-  };
-
-  meta = with lib; {
-    description = "QT GUI for Connman with system tray icon";
-    mainProgram = "cmst";
-    homepage = "https://github.com/andrew-bibb/cmst";
-    maintainers = with maintainers; [
-      matejc
-      romildo
-    ];
-    platforms = platforms.linux;
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1c016abf7744..3e784aac07e9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2302,8 +2302,6 @@ with pkgs;
     ;
   citrix_workspace = citrix_workspace_25_05_0;
 
-  cmst = libsForQt5.callPackage ../tools/networking/cmst { };
-
   colord-gtk4 = colord-gtk.override { withGtk4 = true; };
 
   connmanFull = connman.override {
