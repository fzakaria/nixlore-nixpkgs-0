From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] qjournalctl: migrate to pkgs/by-name
Date: Wed, 29 Oct 2025 03:12:08 +0000
Message-ID: <456661.patch.4950b3c98d53@nixpkgs.nixlore.dev>
In-Reply-To: <456661@nixpkgs.nixlore.dev>
References: <456661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456661/commits/4950b3c98d53db5d3f30ac3dfae55f399186342a
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/qjournalctl/default.nix            | 46 -------------------
 pkgs/by-name/qj/qjournalctl/package.nix       | 44 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 44 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/applications/system/qjournalctl/default.nix
 create mode 100644 pkgs/by-name/qj/qjournalctl/package.nix

diff --git a/pkgs/applications/system/qjournalctl/default.nix b/pkgs/applications/system/qjournalctl/default.nix
deleted file mode 100644
index 4e4bbafa37ad..000000000000
--- a/pkgs/applications/system/qjournalctl/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  qtbase,
-  qmake,
-  pkg-config,
-  libssh,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "qjournalctl";
-  version = "0.6.4";
-
-  src = fetchFromGitHub {
-    owner = "pentix";
-    repo = "qjournalctl";
-    rev = "v${version}";
-    sha256 = "sha256-anNNzqjbIaQI+MAwwMwzy6v4SKqi4u9F5IbFBErm4q8=";
-  };
-
-  postPatch = ''
-    substituteInPlace qjournalctl.pro --replace /usr/ $out/
-  '';
-
-  nativeBuildInputs = [
-    qmake
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    libssh
-    qtbase
-  ];
-
-  meta = with lib; {
-    description = "Qt-based graphical user interface for systemd's journalctl command";
-    mainProgram = "qjournalctl";
-    homepage = "https://github.com/pentix/qjournalctl";
-    license = licenses.gpl3Only;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ romildo ];
-  };
-}
diff --git a/pkgs/by-name/qj/qjournalctl/package.nix b/pkgs/by-name/qj/qjournalctl/package.nix
new file mode 100644
index 000000000000..85fd6af3fe6d
--- /dev/null
+++ b/pkgs/by-name/qj/qjournalctl/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  libssh,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "qjournalctl";
+  version = "0.6.4";
+
+  src = fetchFromGitHub {
+    owner = "pentix";
+    repo = "qjournalctl";
+    rev = "v${version}";
+    sha256 = "sha256-anNNzqjbIaQI+MAwwMwzy6v4SKqi4u9F5IbFBErm4q8=";
+  };
+
+  postPatch = ''
+    substituteInPlace qjournalctl.pro --replace /usr/ $out/
+  '';
+
+  nativeBuildInputs = [
+    libsForQt5.qmake
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libssh
+    libsForQt5.qtbase
+  ];
+
+  meta = with lib; {
+    description = "Qt-based graphical user interface for systemd's journalctl command";
+    mainProgram = "qjournalctl";
+    homepage = "https://github.com/pentix/qjournalctl";
+    license = licenses.gpl3Only;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ romildo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fcdf19681d64..7e2cf4d6e68c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3857,8 +3857,6 @@ with pkgs;
 
   qlcplus = libsForQt5.callPackage ../applications/misc/qlcplus { };
 
-  qjournalctl = libsForQt5.callPackage ../applications/system/qjournalctl { };
-
   qjoypad = libsForQt5.callPackage ../tools/misc/qjoypad { };
 
   qmarkdowntextedit = libsForQt5.callPackage ../development/libraries/qmarkdowntextedit { };
