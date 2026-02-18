From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] jwm-settings-manager: migrate to by-name
Date: Wed, 18 Feb 2026 19:53:29 +0000
Message-ID: <491851.patch.79f878cdd083@nixpkgs.nixlore.dev>
In-Reply-To: <491851@nixpkgs.nixlore.dev>
References: <491851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491851/commits/79f878cdd08326565b8ed2ab665d73fcc24b8d25
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jwm/jwm-settings-manager.nix              | 58 -------------------
 .../jw/jwm-settings-manager/package.nix       | 58 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 58 insertions(+), 60 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/jwm/jwm-settings-manager.nix
 create mode 100644 pkgs/by-name/jw/jwm-settings-manager/package.nix

diff --git a/pkgs/applications/window-managers/jwm/jwm-settings-manager.nix b/pkgs/applications/window-managers/jwm/jwm-settings-manager.nix
deleted file mode 100644
index ba57e5bae6f7..000000000000
--- a/pkgs/applications/window-managers/jwm/jwm-settings-manager.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchbzr,
-  cmake,
-  pkg-config,
-  gettext,
-  libxpm,
-  libGL,
-  fltk,
-  hicolor-icon-theme,
-  glib,
-  gnome2,
-  which,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "jwm-settings-manager";
-  version = "2019-01-27";
-
-  src = fetchbzr {
-    url = "lp:${pname}";
-    rev = "292";
-    sha256 = "1yqc1ac2pbkc88z7p1qags1jygdlr5y1rhc5mx6gapcf54bk0lmi";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    gettext
-  ];
-
-  buildInputs = [
-    libxpm
-    libGL
-    fltk
-    hicolor-icon-theme
-    which # needed at runtime to locate optional programs
-    glib.bin # provides gsettings
-    gnome2.GConf # provides gconftool-2
-  ];
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)" \
-      --replace-fail 'CMAKE_INSTALL_PREFIX "/usr"' "CMAKE_INSTALL_PREFIX $out"
-    substituteInPlace data/CMakeLists.txt \
-      --replace-fail 'DESTINATION usr/share' "DESTINATION share"
-  '';
-
-  meta = {
-    description = "Full configuration manager for JWM";
-    homepage = "https://joewing.net/projects/jwm";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.romildo ];
-  };
-}
diff --git a/pkgs/by-name/jw/jwm-settings-manager/package.nix b/pkgs/by-name/jw/jwm-settings-manager/package.nix
new file mode 100644
index 000000000000..ba57e5bae6f7
--- /dev/null
+++ b/pkgs/by-name/jw/jwm-settings-manager/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchbzr,
+  cmake,
+  pkg-config,
+  gettext,
+  libxpm,
+  libGL,
+  fltk,
+  hicolor-icon-theme,
+  glib,
+  gnome2,
+  which,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "jwm-settings-manager";
+  version = "2019-01-27";
+
+  src = fetchbzr {
+    url = "lp:${pname}";
+    rev = "292";
+    sha256 = "1yqc1ac2pbkc88z7p1qags1jygdlr5y1rhc5mx6gapcf54bk0lmi";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    gettext
+  ];
+
+  buildInputs = [
+    libxpm
+    libGL
+    fltk
+    hicolor-icon-theme
+    which # needed at runtime to locate optional programs
+    glib.bin # provides gsettings
+    gnome2.GConf # provides gconftool-2
+  ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)" \
+      --replace-fail 'CMAKE_INSTALL_PREFIX "/usr"' "CMAKE_INSTALL_PREFIX $out"
+    substituteInPlace data/CMakeLists.txt \
+      --replace-fail 'DESTINATION usr/share' "DESTINATION share"
+  '';
+
+  meta = {
+    description = "Full configuration manager for JWM";
+    homepage = "https://joewing.net/projects/jwm";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.romildo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d09e92d78167..64c35b16c952 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9772,8 +9772,6 @@ with pkgs;
 
   jackmix_jack1 = jackmix.override { jack = jack1; };
 
-  jwm-settings-manager = callPackage ../applications/window-managers/jwm/jwm-settings-manager.nix { };
-
   inherit (callPackage ../applications/networking/cluster/k3s { })
     k3s_1_33
     k3s_1_34
