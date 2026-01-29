From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] backintime-common: migrate to by-name
Date: Thu, 29 Jan 2026 18:47:56 +0000
Message-ID: <485106.patch.2189c5038fec@nixpkgs.nixlore.dev>
In-Reply-To: <485106@nixpkgs.nixlore.dev>
References: <485106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485106/commits/2189c5038fececcab42b7d9969f59c404adec882
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/sync/backintime/common.nix     | 84 -------------------
 .../networking/sync/backintime/qt.nix         | 82 ------------------
 pkgs/by-name/ba/backintime-common/package.nix | 84 +++++++++++++++++++
 pkgs/by-name/ba/backintime-qt/package.nix     | 80 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 -
 5 files changed, 164 insertions(+), 170 deletions(-)
 delete mode 100644 pkgs/applications/networking/sync/backintime/common.nix
 delete mode 100644 pkgs/applications/networking/sync/backintime/qt.nix
 create mode 100644 pkgs/by-name/ba/backintime-common/package.nix
 create mode 100644 pkgs/by-name/ba/backintime-qt/package.nix

diff --git a/pkgs/applications/networking/sync/backintime/common.nix b/pkgs/applications/networking/sync/backintime/common.nix
deleted file mode 100644
index bff2db1cff81..000000000000
--- a/pkgs/applications/networking/sync/backintime/common.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  makeWrapper,
-  gettext,
-  python3,
-  rsync,
-  cron,
-  openssh,
-  sshfs-fuse,
-  encfs,
-}:
-
-let
-  python' = python3.withPackages (
-    ps: with ps; [
-      dbus-python
-      keyring
-      packaging
-    ]
-  );
-
-  apps = lib.makeBinPath [
-    openssh
-    python'
-    cron
-    rsync
-    sshfs-fuse
-    encfs
-  ];
-in
-stdenv.mkDerivation rec {
-  pname = "backintime-common";
-  version = "1.5.6";
-
-  src = fetchFromGitHub {
-    owner = "bit-team";
-    repo = "backintime";
-    rev = "v${version}";
-    sha256 = "sha256-y9uo/6R9OXK9hqUD0pCLJXF2B80lr2gXf6v8+Ca6u5M=";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    gettext
-  ];
-  buildInputs = [ python' ];
-
-  installFlags = [ "DEST=$(out)" ];
-
-  configureFlags = [ "--python=${lib.getExe python'}" ];
-
-  preConfigure = ''
-    patchShebangs --build updateversion.sh
-    cd common
-    substituteInPlace configure \
-      --replace-fail "/.." "" \
-      --replace-fail "share/backintime" "${python'.sitePackages}/backintime"
-    substituteInPlace "backintime" "backintime-askpass" \
-      --replace-fail "share" "${python'.sitePackages}"
-  '';
-
-  dontAddPrefix = true;
-
-  preFixup = ''
-    wrapProgram "$out/bin/backintime" \
-      --prefix PATH : ${apps}
-  '';
-
-  meta = {
-    homepage = "https://github.com/bit-team/backintime";
-    description = "Simple backup tool for Linux";
-    license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ stephen-huan ];
-    platforms = lib.platforms.linux;
-    mainProgram = "backintime";
-    longDescription = ''
-      Back In Time is a simple backup tool (on top of rsync) for Linux
-      inspired from "flyback project" and "TimeVault". The backup is
-      done by taking snapshots of a specified set of directories.
-    '';
-  };
-}
diff --git a/pkgs/applications/networking/sync/backintime/qt.nix b/pkgs/applications/networking/sync/backintime/qt.nix
deleted file mode 100644
index 2708997a45b6..000000000000
--- a/pkgs/applications/networking/sync/backintime/qt.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  lib,
-  stdenv,
-  backintime-common,
-  python3,
-  polkit,
-  which,
-  su,
-  coreutils,
-  util-linux,
-  wrapQtAppsHook,
-  qtbase,
-  qtwayland,
-}:
-
-let
-  python' = python3.withPackages (
-    ps: with ps; [
-      pyqt6
-      backintime-common
-      packaging
-    ]
-  );
-in
-stdenv.mkDerivation {
-  inherit (backintime-common)
-    version
-    src
-    installFlags
-    meta
-    dontAddPrefix
-    ;
-
-  pname = "backintime-qt";
-
-  buildInputs = [
-    python'
-    backintime-common
-    qtbase
-    qtwayland
-  ];
-
-  nativeBuildInputs = backintime-common.nativeBuildInputs or [ ] ++ [
-    wrapQtAppsHook
-  ];
-
-  configureFlags = [ "--python=${lib.getExe python'}" ];
-
-  preConfigure = ''
-    patchShebangs --build updateversion.sh
-    cd qt
-    substituteInPlace qttools_path.py \
-      --replace "__file__, os.pardir, os.pardir" '"${backintime-common}/${python'.sitePackages}/backintime"'
-  '';
-
-  preFixup = ''
-    wrapQtApp "$out/bin/backintime-qt" \
-      --prefix PATH : "${lib.getBin backintime-common}/bin:$PATH"
-
-    substituteInPlace "$out/share/polkit-1/actions/net.launchpad.backintime.policy" \
-      --replace-fail "/usr/bin/backintime-qt" "$out/bin/backintime-qt"
-
-    substituteInPlace "$out/share/applications/backintime-qt-root.desktop" \
-      --replace-fail "/usr/bin/backintime-qt" "backintime-qt"
-
-    substituteInPlace "$out/share/backintime/qt/serviceHelper.py" \
-      --replace-fail "'which'" "'${lib.getExe which}'" \
-      --replace-fail "/bin/su" "${lib.getBin su}/bin/su" \
-      --replace-fail "/usr/bin/backintime" "${lib.getExe backintime-common}" \
-      --replace-fail "/usr/bin/nice" "${lib.getBin coreutils}/bin/nice" \
-      --replace-fail "/usr/bin/ionice" "${lib.getBin util-linux}/bin/ionice"
-
-    substituteInPlace "$out/share/dbus-1/system-services/net.launchpad.backintime.serviceHelper.service" \
-      --replace-fail "/usr/share/backintime" "$out/share/backintime"
-
-    substituteInPlace "$out/bin/backintime-qt_polkit" \
-      --replace-fail "/usr/bin/backintime-qt" "$out/bin/backintime-qt"
-
-    wrapProgram "$out/bin/backintime-qt_polkit" \
-      --prefix PATH : "${lib.getBin polkit}/bin:$PATH"
-  '';
-}
diff --git a/pkgs/by-name/ba/backintime-common/package.nix b/pkgs/by-name/ba/backintime-common/package.nix
new file mode 100644
index 000000000000..bff2db1cff81
--- /dev/null
+++ b/pkgs/by-name/ba/backintime-common/package.nix
@@ -0,0 +1,84 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  makeWrapper,
+  gettext,
+  python3,
+  rsync,
+  cron,
+  openssh,
+  sshfs-fuse,
+  encfs,
+}:
+
+let
+  python' = python3.withPackages (
+    ps: with ps; [
+      dbus-python
+      keyring
+      packaging
+    ]
+  );
+
+  apps = lib.makeBinPath [
+    openssh
+    python'
+    cron
+    rsync
+    sshfs-fuse
+    encfs
+  ];
+in
+stdenv.mkDerivation rec {
+  pname = "backintime-common";
+  version = "1.5.6";
+
+  src = fetchFromGitHub {
+    owner = "bit-team";
+    repo = "backintime";
+    rev = "v${version}";
+    sha256 = "sha256-y9uo/6R9OXK9hqUD0pCLJXF2B80lr2gXf6v8+Ca6u5M=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    gettext
+  ];
+  buildInputs = [ python' ];
+
+  installFlags = [ "DEST=$(out)" ];
+
+  configureFlags = [ "--python=${lib.getExe python'}" ];
+
+  preConfigure = ''
+    patchShebangs --build updateversion.sh
+    cd common
+    substituteInPlace configure \
+      --replace-fail "/.." "" \
+      --replace-fail "share/backintime" "${python'.sitePackages}/backintime"
+    substituteInPlace "backintime" "backintime-askpass" \
+      --replace-fail "share" "${python'.sitePackages}"
+  '';
+
+  dontAddPrefix = true;
+
+  preFixup = ''
+    wrapProgram "$out/bin/backintime" \
+      --prefix PATH : ${apps}
+  '';
+
+  meta = {
+    homepage = "https://github.com/bit-team/backintime";
+    description = "Simple backup tool for Linux";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ stephen-huan ];
+    platforms = lib.platforms.linux;
+    mainProgram = "backintime";
+    longDescription = ''
+      Back In Time is a simple backup tool (on top of rsync) for Linux
+      inspired from "flyback project" and "TimeVault". The backup is
+      done by taking snapshots of a specified set of directories.
+    '';
+  };
+}
diff --git a/pkgs/by-name/ba/backintime-qt/package.nix b/pkgs/by-name/ba/backintime-qt/package.nix
new file mode 100644
index 000000000000..f6fda4423672
--- /dev/null
+++ b/pkgs/by-name/ba/backintime-qt/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  backintime-common,
+  python3,
+  polkit,
+  which,
+  su,
+  coreutils,
+  util-linux,
+  qt6,
+}:
+
+let
+  python' = python3.withPackages (
+    ps: with ps; [
+      pyqt6
+      backintime-common
+      packaging
+    ]
+  );
+in
+stdenv.mkDerivation {
+  inherit (backintime-common)
+    version
+    src
+    installFlags
+    meta
+    dontAddPrefix
+    ;
+
+  pname = "backintime-qt";
+
+  buildInputs = [
+    python'
+    backintime-common
+    qt6.qtbase
+    qt6.qtwayland
+  ];
+
+  nativeBuildInputs = backintime-common.nativeBuildInputs or [ ] ++ [
+    qt6.wrapQtAppsHook
+  ];
+
+  configureFlags = [ "--python=${lib.getExe python'}" ];
+
+  preConfigure = ''
+    patchShebangs --build updateversion.sh
+    cd qt
+    substituteInPlace qttools_path.py \
+      --replace "__file__, os.pardir, os.pardir" '"${backintime-common}/${python'.sitePackages}/backintime"'
+  '';
+
+  preFixup = ''
+    wrapQtApp "$out/bin/backintime-qt" \
+      --prefix PATH : "${lib.getBin backintime-common}/bin:$PATH"
+
+    substituteInPlace "$out/share/polkit-1/actions/net.launchpad.backintime.policy" \
+      --replace-fail "/usr/bin/backintime-qt" "$out/bin/backintime-qt"
+
+    substituteInPlace "$out/share/applications/backintime-qt-root.desktop" \
+      --replace-fail "/usr/bin/backintime-qt" "backintime-qt"
+
+    substituteInPlace "$out/share/backintime/qt/serviceHelper.py" \
+      --replace-fail "'which'" "'${lib.getExe which}'" \
+      --replace-fail "/bin/su" "${lib.getBin su}/bin/su" \
+      --replace-fail "/usr/bin/backintime" "${lib.getExe backintime-common}" \
+      --replace-fail "/usr/bin/nice" "${lib.getBin coreutils}/bin/nice" \
+      --replace-fail "/usr/bin/ionice" "${lib.getBin util-linux}/bin/ionice"
+
+    substituteInPlace "$out/share/dbus-1/system-services/net.launchpad.backintime.serviceHelper.service" \
+      --replace-fail "/usr/share/backintime" "$out/share/backintime"
+
+    substituteInPlace "$out/bin/backintime-qt_polkit" \
+      --replace-fail "/usr/bin/backintime-qt" "$out/bin/backintime-qt"
+
+    wrapProgram "$out/bin/backintime-qt_polkit" \
+      --prefix PATH : "${lib.getBin polkit}/bin:$PATH"
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c1d32861a943..1bbc3078f6e9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9895,10 +9895,6 @@ with pkgs;
 
   awesomebump = libsForQt5.callPackage ../applications/graphics/awesomebump { };
 
-  backintime-common = callPackage ../applications/networking/sync/backintime/common.nix { };
-
-  backintime-qt = qt6.callPackage ../applications/networking/sync/backintime/qt.nix { };
-
   backintime = backintime-qt;
 
   bespokesynth-with-vst2 = bespokesynth.override {
