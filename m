From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] iannix: modernize, move to by-name/
Date: Mon, 20 Oct 2025 23:38:53 +0000
Message-ID: <454022.patch.d29beaf0a8a6@nixpkgs.nixlore.dev>
In-Reply-To: <454022@nixpkgs.nixlore.dev>
References: <454022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454022/commits/d29beaf0a8a63b03eb9c094157227bf16a92657c
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/iannix/default.nix | 45 ----------------------
 pkgs/by-name/ia/iannix/package.nix         | 45 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 45 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/applications/audio/iannix/default.nix
 create mode 100644 pkgs/by-name/ia/iannix/package.nix

diff --git a/pkgs/applications/audio/iannix/default.nix b/pkgs/applications/audio/iannix/default.nix
deleted file mode 100644
index a6b3cd769205..000000000000
--- a/pkgs/applications/audio/iannix/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  mkDerivation,
-  lib,
-  fetchFromGitHub,
-  alsa-lib,
-  pkg-config,
-  qtbase,
-  qtscript,
-  qmake,
-}:
-
-mkDerivation {
-  pname = "iannix";
-  version = "unstable-2020-12-09";
-
-  src = fetchFromGitHub {
-    owner = "iannix";
-    repo = "IanniX";
-    rev = "287b51d9b90b3e16ae206c0c4292599619f7b159";
-    sha256 = "AhoP+Ok78Vk8Aee/RP572hJeM8O7v2ZTvFalOZZqRy8=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    qmake
-  ];
-  buildInputs = [
-    alsa-lib
-    qtbase
-    qtscript
-  ];
-
-  qmakeFlags = [ "PREFIX=/" ];
-
-  installFlags = [ "INSTALL_ROOT=$(out)" ];
-
-  meta = with lib; {
-    description = "Graphical open-source sequencer";
-    mainProgram = "iannix";
-    homepage = "https://www.iannix.org/";
-    license = licenses.lgpl3;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ freezeboy ];
-  };
-}
diff --git a/pkgs/by-name/ia/iannix/package.nix b/pkgs/by-name/ia/iannix/package.nix
new file mode 100644
index 000000000000..88558e8854d8
--- /dev/null
+++ b/pkgs/by-name/ia/iannix/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  alsa-lib,
+  pkg-config,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "iannix";
+  version = "unstable-2020-12-09";
+
+  src = fetchFromGitHub {
+    owner = "iannix";
+    repo = "IanniX";
+    rev = "287b51d9b90b3e16ae206c0c4292599619f7b159";
+    sha256 = "AhoP+Ok78Vk8Aee/RP572hJeM8O7v2ZTvFalOZZqRy8=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    libsForQt5.qmake
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    alsa-lib
+    libsForQt5.qtbase
+    libsForQt5.qtscript
+  ];
+
+  qmakeFlags = [ "PREFIX=/" ];
+
+  installFlags = [ "INSTALL_ROOT=$(out)" ];
+
+  meta = {
+    description = "Graphical open-source sequencer";
+    mainProgram = "iannix";
+    homepage = "https://www.iannix.org/";
+    license = lib.licenses.lgpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ freezeboy ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e5d5a48b9acd..d2eec1a33298 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3076,8 +3076,6 @@ with pkgs;
 
   hyphenDicts = recurseIntoAttrs (callPackages ../development/libraries/hyphen/dictionaries.nix { });
 
-  iannix = libsForQt5.callPackage ../applications/audio/iannix { };
-
   iaito = libsForQt5.callPackage ../tools/security/iaito { };
 
   icemon = libsForQt5.callPackage ../applications/networking/icemon { };
