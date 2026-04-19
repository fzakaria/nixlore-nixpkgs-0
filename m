From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] fcitx5: migrate to by-name
Date: Sun, 19 Apr 2026 21:25:51 +0000
Message-ID: <511568.patch.8aebbf1d816c@nixpkgs.nixlore.dev>
In-Reply-To: <511568@nixpkgs.nixlore.dev>
References: <511568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511568/commits/8aebbf1d816caac98dbc89360c6041752cb050fd
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5/package.nix         | 119 +++++++++++++++++++++
 pkgs/by-name/fc/fcitx5/update.py           |  51 +++++++++
 pkgs/tools/inputmethods/fcitx5/default.nix | 119 ---------------------
 pkgs/tools/inputmethods/fcitx5/update.py   |  51 ---------
 pkgs/top-level/all-packages.nix            |   2 -
 5 files changed, 170 insertions(+), 172 deletions(-)
 create mode 100644 pkgs/by-name/fc/fcitx5/package.nix
 create mode 100755 pkgs/by-name/fc/fcitx5/update.py
 delete mode 100644 pkgs/tools/inputmethods/fcitx5/default.nix
 delete mode 100755 pkgs/tools/inputmethods/fcitx5/update.py

diff --git a/pkgs/by-name/fc/fcitx5/package.nix b/pkgs/by-name/fc/fcitx5/package.nix
new file mode 100644
index 000000000000..42123c74edcc
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5/package.nix
@@ -0,0 +1,119 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchFromGitHub,
+  pkg-config,
+  buildPackages,
+  cmake,
+  extra-cmake-modules,
+  wayland-scanner,
+  cairo,
+  pango,
+  expat,
+  fribidi,
+  wayland,
+  systemd,
+  wayland-protocols,
+  nlohmann_json,
+  isocodes,
+  xkeyboard_config,
+  enchant,
+  gdk-pixbuf,
+  libGL,
+  libuuid,
+  libselinux,
+  libxdmcp,
+  libsepol,
+  libxkbcommon,
+  libthai,
+  libdatrie,
+  libxcb-keysyms,
+  libxcb-util,
+  libxcb-wm,
+  xcb-imdkit,
+  libxkbfile,
+  nixosTests,
+  gettext,
+}:
+let
+  enDictVer = "20121020";
+  enDict = fetchurl {
+    url = "https://download.fcitx-im.org/data/en_dict-${enDictVer}.tar.gz";
+    hash = "sha256-xEpdeEeSXuqeTS0EdI1ELNKN2SmaC1cu99kerE9abOs=";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "fcitx5";
+  version = "5.1.19";
+
+  src = fetchFromGitHub {
+    owner = "fcitx";
+    repo = pname;
+    rev = version;
+    hash = "sha256-ZsGRVuUpWIJnsSqcAQcerxvwWIRaGdAO2FM1k3D3g0M=";
+    fetchSubmodules = true;
+  };
+
+  prePatch = ''
+    ln -s ${enDict} src/modules/spell/$(stripHash ${enDict})
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    pkg-config
+    wayland-scanner
+    gettext
+  ];
+
+  buildInputs = [
+    expat
+    isocodes
+    cairo
+    enchant
+    pango
+    libthai
+    libdatrie
+    fribidi
+    systemd
+    gdk-pixbuf
+    wayland
+    wayland-protocols
+    nlohmann_json
+    libGL
+    libuuid
+    libselinux
+    libsepol
+    libxdmcp
+    libxkbcommon
+    libxcb-util
+    libxcb-wm
+    libxcb-keysyms
+    xcb-imdkit
+    xkeyboard_config
+    libxkbfile
+  ];
+
+  cmakeFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    (lib.cmakeFeature "CMAKE_CROSSCOMPILING_EMULATOR" (stdenv.hostPlatform.emulator buildPackages))
+  ];
+
+  strictDeps = true;
+
+  passthru = {
+    updateScript = ./update.py;
+    tests = {
+      inherit (nixosTests) fcitx5;
+    };
+  };
+
+  meta = {
+    description = "Next generation of fcitx";
+    homepage = "https://github.com/fcitx/fcitx5";
+    license = lib.licenses.lgpl21Plus;
+    mainProgram = "fcitx5";
+    maintainers = with lib.maintainers; [ poscat ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/fc/fcitx5/update.py b/pkgs/by-name/fc/fcitx5/update.py
new file mode 100755
index 000000000000..74c0a8311603
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5/update.py
@@ -0,0 +1,51 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i python3 -p nix-update python3Packages.requests
+
+import requests
+import subprocess
+
+REPOS = [
+        ( "fcitx", "libime" ),
+        ( "fcitx", "xcb-imdkit"),
+
+        ( "fcitx", "fcitx5" ),
+        ( "fcitx", "fcitx5-anthy" ),
+        ( "fcitx", "fcitx5-chewing" ),
+        ( "fcitx", "fcitx5-chinese-addons" ),
+        ( "fcitx", "fcitx5-configtool" ),
+        ( "fcitx", "fcitx5-gtk" ),
+        ( "fcitx", "fcitx5-hangul" ),
+        ( "fcitx", "fcitx5-lua" ),
+        ( "fcitx", "fcitx5-m17n" ),
+        ( "fcitx", "fcitx5-qt" ),
+        ( "fcitx", "fcitx5-rime" ),
+        ( "fcitx", "fcitx5-skk" ),
+        ( "fcitx", "fcitx5-table-extra" ),
+        ( "fcitx", "fcitx5-table-other" ),
+        ( "fcitx", "fcitx5-unikey" ),
+        ( "fcitx", "fcitx5-unikey" ),
+
+        ( "ray2501", "fcitx5-array" )
+        ]
+
+QT_REPOS = [
+        "fcitx5-chinese-addons",
+        "fcitx5-configtool",
+        "fcitx5-qt",
+        "fcitx5-unikey",
+        ]
+
+def get_latest_tag(repo, owner):
+    r = requests.get('https://api.github.com/repos/{}/{}/tags'.format(owner,repo))
+    return r.json()[0].get("name")
+
+def main():
+    for (owner, repo) in REPOS:
+        rev = get_latest_tag(repo, owner)
+        if repo in QT_REPOS:
+            subprocess.run(["nix-update", "--commit", "--version", rev, "qt6Packages.{}".format(repo)])
+        else:
+            subprocess.run(["nix-update", "--commit", "--version", rev, repo])
+
+if __name__ == "__main__":
+    main ()
diff --git a/pkgs/tools/inputmethods/fcitx5/default.nix b/pkgs/tools/inputmethods/fcitx5/default.nix
deleted file mode 100644
index 42123c74edcc..000000000000
--- a/pkgs/tools/inputmethods/fcitx5/default.nix
+++ /dev/null
@@ -1,119 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchFromGitHub,
-  pkg-config,
-  buildPackages,
-  cmake,
-  extra-cmake-modules,
-  wayland-scanner,
-  cairo,
-  pango,
-  expat,
-  fribidi,
-  wayland,
-  systemd,
-  wayland-protocols,
-  nlohmann_json,
-  isocodes,
-  xkeyboard_config,
-  enchant,
-  gdk-pixbuf,
-  libGL,
-  libuuid,
-  libselinux,
-  libxdmcp,
-  libsepol,
-  libxkbcommon,
-  libthai,
-  libdatrie,
-  libxcb-keysyms,
-  libxcb-util,
-  libxcb-wm,
-  xcb-imdkit,
-  libxkbfile,
-  nixosTests,
-  gettext,
-}:
-let
-  enDictVer = "20121020";
-  enDict = fetchurl {
-    url = "https://download.fcitx-im.org/data/en_dict-${enDictVer}.tar.gz";
-    hash = "sha256-xEpdeEeSXuqeTS0EdI1ELNKN2SmaC1cu99kerE9abOs=";
-  };
-in
-stdenv.mkDerivation rec {
-  pname = "fcitx5";
-  version = "5.1.19";
-
-  src = fetchFromGitHub {
-    owner = "fcitx";
-    repo = pname;
-    rev = version;
-    hash = "sha256-ZsGRVuUpWIJnsSqcAQcerxvwWIRaGdAO2FM1k3D3g0M=";
-    fetchSubmodules = true;
-  };
-
-  prePatch = ''
-    ln -s ${enDict} src/modules/spell/$(stripHash ${enDict})
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    pkg-config
-    wayland-scanner
-    gettext
-  ];
-
-  buildInputs = [
-    expat
-    isocodes
-    cairo
-    enchant
-    pango
-    libthai
-    libdatrie
-    fribidi
-    systemd
-    gdk-pixbuf
-    wayland
-    wayland-protocols
-    nlohmann_json
-    libGL
-    libuuid
-    libselinux
-    libsepol
-    libxdmcp
-    libxkbcommon
-    libxcb-util
-    libxcb-wm
-    libxcb-keysyms
-    xcb-imdkit
-    xkeyboard_config
-    libxkbfile
-  ];
-
-  cmakeFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-    (lib.cmakeFeature "CMAKE_CROSSCOMPILING_EMULATOR" (stdenv.hostPlatform.emulator buildPackages))
-  ];
-
-  strictDeps = true;
-
-  passthru = {
-    updateScript = ./update.py;
-    tests = {
-      inherit (nixosTests) fcitx5;
-    };
-  };
-
-  meta = {
-    description = "Next generation of fcitx";
-    homepage = "https://github.com/fcitx/fcitx5";
-    license = lib.licenses.lgpl21Plus;
-    mainProgram = "fcitx5";
-    maintainers = with lib.maintainers; [ poscat ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/tools/inputmethods/fcitx5/update.py b/pkgs/tools/inputmethods/fcitx5/update.py
deleted file mode 100755
index 74c0a8311603..000000000000
--- a/pkgs/tools/inputmethods/fcitx5/update.py
+++ /dev/null
@@ -1,51 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i python3 -p nix-update python3Packages.requests
-
-import requests
-import subprocess
-
-REPOS = [
-        ( "fcitx", "libime" ),
-        ( "fcitx", "xcb-imdkit"),
-
-        ( "fcitx", "fcitx5" ),
-        ( "fcitx", "fcitx5-anthy" ),
-        ( "fcitx", "fcitx5-chewing" ),
-        ( "fcitx", "fcitx5-chinese-addons" ),
-        ( "fcitx", "fcitx5-configtool" ),
-        ( "fcitx", "fcitx5-gtk" ),
-        ( "fcitx", "fcitx5-hangul" ),
-        ( "fcitx", "fcitx5-lua" ),
-        ( "fcitx", "fcitx5-m17n" ),
-        ( "fcitx", "fcitx5-qt" ),
-        ( "fcitx", "fcitx5-rime" ),
-        ( "fcitx", "fcitx5-skk" ),
-        ( "fcitx", "fcitx5-table-extra" ),
-        ( "fcitx", "fcitx5-table-other" ),
-        ( "fcitx", "fcitx5-unikey" ),
-        ( "fcitx", "fcitx5-unikey" ),
-
-        ( "ray2501", "fcitx5-array" )
-        ]
-
-QT_REPOS = [
-        "fcitx5-chinese-addons",
-        "fcitx5-configtool",
-        "fcitx5-qt",
-        "fcitx5-unikey",
-        ]
-
-def get_latest_tag(repo, owner):
-    r = requests.get('https://api.github.com/repos/{}/{}/tags'.format(owner,repo))
-    return r.json()[0].get("name")
-
-def main():
-    for (owner, repo) in REPOS:
-        rev = get_latest_tag(repo, owner)
-        if repo in QT_REPOS:
-            subprocess.run(["nix-update", "--commit", "--version", rev, "qt6Packages.{}".format(repo)])
-        else:
-            subprocess.run(["nix-update", "--commit", "--version", rev, repo])
-
-if __name__ == "__main__":
-    main ()
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 72e0845800e5..2e2b8b98b493 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2258,8 +2258,6 @@ with pkgs;
 
   chewing-editor = libsForQt5.callPackage ../applications/misc/chewing-editor { };
 
-  fcitx5 = callPackage ../tools/inputmethods/fcitx5 { };
-
   fcitx5-bamboo = callPackage ../tools/inputmethods/fcitx5/fcitx5-bamboo.nix { };
 
   fcitx5-skk = qt6Packages.callPackage ../tools/inputmethods/fcitx5/fcitx5-skk.nix { };
