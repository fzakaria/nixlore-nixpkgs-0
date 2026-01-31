From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] qmasterpassword: move to by-name, rename
Date: Sat, 31 Jan 2026 21:26:49 +0000
Message-ID: <485734.patch.1619cf00fd62@nixpkgs.nixlore.dev>
In-Reply-To: <485734@nixpkgs.nixlore.dev>
References: <485734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485734/commits/1619cf00fd6213891a18d8a8bcfd36faf7e29927
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/qMasterPassword/default.nix          | 95 -------------------
 pkgs/by-name/qm/qmasterpassword/package.nix   | 91 ++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  4 +-
 4 files changed, 93 insertions(+), 98 deletions(-)
 delete mode 100644 pkgs/applications/misc/qMasterPassword/default.nix
 create mode 100644 pkgs/by-name/qm/qmasterpassword/package.nix

diff --git a/pkgs/applications/misc/qMasterPassword/default.nix b/pkgs/applications/misc/qMasterPassword/default.nix
deleted file mode 100644
index d7078b2be9c9..000000000000
--- a/pkgs/applications/misc/qMasterPassword/default.nix
+++ /dev/null
@@ -1,95 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  libx11,
-  libxtst,
-  cmake,
-  qtbase,
-  qttools,
-  qtwayland,
-  openssl,
-  libscrypt,
-  wrapQtAppsHook,
-  testers,
-  qMasterPassword,
-  x11Support ? true,
-  waylandSupport ? false,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "qMasterPassword";
-  version = "2.0.3";
-
-  src = fetchFromGitHub {
-    owner = "bkueng";
-    repo = "qMasterPassword";
-    rev = "v${version}";
-    hash = "sha256-kNVdE42JFzl6HO84b793gseMhcDyiGzQCmhh6zh2epc=";
-  };
-
-  buildInputs = [
-    qtbase
-    qtwayland
-    openssl
-    libscrypt
-  ]
-  ++ lib.optionals x11Support [
-    libx11
-    libxtst
-  ];
-  nativeBuildInputs = [
-    cmake
-    qttools
-    wrapQtAppsHook
-  ];
-  cmakeFlags = lib.optionals waylandSupport [
-    "-DDISABLE_FILL_FORM_SHORTCUTS=1"
-  ];
-
-  # Upstream install is mostly defunct. It hardcodes target.path and doesn't
-  # install anything but the binary.
-  installPhase =
-    if stdenv.hostPlatform.isDarwin then
-      ''
-        mkdir -p "$out"/{Applications,bin}
-        mv qMasterPassword.app "$out"/Applications/
-        ln -s ../Applications/qMasterPassword.app/Contents/MacOS/qMasterPassword "$out"/bin/qMasterPassword
-      ''
-    else
-      ''
-        mkdir -p $out/bin
-        mkdir -p $out/share/{applications,doc/qMasterPassword,icons/qmasterpassword,icons/hicolor/512x512/apps,qMasterPassword/translations}
-        cp qMasterPassword $out/bin
-        cp $src/data/qMasterPassword.desktop $out/share/applications
-        cp $src/LICENSE $src/README.md $out/share/doc/qMasterPassword
-        cp $src/data/icons/app_icon.png $out/share/icons/hicolor/512x512/apps/qmasterpassword.png
-        cp $src/data/icons/* $out/share/icons/qmasterpassword
-        cp ./translations/translation_de.qm $out/share/qMasterPassword/translations/translation_de.qm
-        cp ./translations/translation_pl.qm $out/share/qMasterPassword/translations/translation_pl.qm
-      '';
-
-  passthru = {
-    tests.version = testers.testVersion {
-      package = qMasterPassword;
-      version = "v${version}";
-    };
-  };
-
-  meta = {
-    description = "Stateless Master Password Manager";
-    mainProgram = "qMasterPassword";
-    longDescription = ''
-      Access all your passwords using only a single master password. But in
-      contrast to other managers it does not store any passwords: Unique
-      passwords are generated from the master password and a site name. This
-      means you automatically get different passwords for each account and
-      there is no password file that can be lost or get stolen. There is also
-      no need to trust any online password service.
-    '';
-    homepage = "https://github.com/bkueng/qMasterPassword";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ teutat3s ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/by-name/qm/qmasterpassword/package.nix b/pkgs/by-name/qm/qmasterpassword/package.nix
new file mode 100644
index 000000000000..0686748a4eab
--- /dev/null
+++ b/pkgs/by-name/qm/qmasterpassword/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libx11,
+  libxtst,
+  cmake,
+  openssl,
+  libscrypt,
+  testers,
+  qt6,
+  x11Support ? true,
+  waylandSupport ? false,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qmasterpassword";
+  version = "2.0.3";
+
+  src = fetchFromGitHub {
+    owner = "bkueng";
+    repo = "qMasterPassword";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-kNVdE42JFzl6HO84b793gseMhcDyiGzQCmhh6zh2epc=";
+  };
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtwayland
+    openssl
+    libscrypt
+  ]
+  ++ lib.optionals x11Support [
+    libx11
+    libxtst
+  ];
+  nativeBuildInputs = [
+    cmake
+    qt6.qttools
+    qt6.wrapQtAppsHook
+  ];
+  cmakeFlags = lib.optionals waylandSupport [
+    "-DDISABLE_FILL_FORM_SHORTCUTS=1"
+  ];
+
+  # Upstream install is mostly defunct. It hardcodes target.path and doesn't
+  # install anything but the binary.
+  installPhase =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        mkdir -p "$out"/{Applications,bin}
+        mv qMasterPassword.app "$out"/Applications/
+        ln -s ../Applications/qMasterPassword.app/Contents/MacOS/qMasterPassword "$out"/bin/qMasterPassword
+      ''
+    else
+      ''
+        mkdir -p $out/bin
+        mkdir -p $out/share/{applications,doc/qMasterPassword,icons/qmasterpassword,icons/hicolor/512x512/apps,qMasterPassword/translations}
+        cp qMasterPassword $out/bin
+        cp $src/data/qMasterPassword.desktop $out/share/applications
+        cp $src/LICENSE $src/README.md $out/share/doc/qMasterPassword
+        cp $src/data/icons/app_icon.png $out/share/icons/hicolor/512x512/apps/qmasterpassword.png
+        cp $src/data/icons/* $out/share/icons/qmasterpassword
+        cp ./translations/translation_de.qm $out/share/qMasterPassword/translations/translation_de.qm
+        cp ./translations/translation_pl.qm $out/share/qMasterPassword/translations/translation_pl.qm
+      '';
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      version = "v${finalAttrs.version}";
+    };
+  };
+
+  meta = {
+    description = "Stateless Master Password Manager";
+    mainProgram = "qMasterPassword";
+    longDescription = ''
+      Access all your passwords using only a single master password. But in
+      contrast to other managers it does not store any passwords: Unique
+      passwords are generated from the master password and a site name. This
+      means you automatically get different passwords for each account and
+      there is no password file that can be lost or get stolen. There is also
+      no need to trust any online password service.
+    '';
+    homepage = "https://github.com/bkueng/qMasterPassword";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ teutat3s ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0433203325ff..e1e0bf36fbf0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1594,6 +1594,7 @@ mapAliases {
   qcachegrind = throw "'qcachegrind' has been removed, as it depends on KDE Gear 5, which has reached EOL"; # Added 2025-08-20
   qes = throw "'qes' has been removed, as it has been merged into shkd"; # Added 2025-12-21
   qflipper = throw "'qflipper' has been renamed to/replaced by 'qFlipper'"; # Converted to throw 2025-10-27
+  qMasterPassword = warnAlias "'qMasterPassword' has been renamed to/replaced by 'qmasterpassword'" qmasterpassword; # Added 2026-02-01
   qnial = throw "'qnial' has been removed due to failing to build and being unmaintained"; # Added 2025-06-26
   qrscan = throw "qrscan has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-19
   qscintilla = throw "'qscintilla' has been renamed to/replaced by 'libsForQt5.qscintilla'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 48d013b1fc56..1e97a967ef31 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12710,9 +12710,7 @@ with pkgs;
     gtk3 = if stdenv.hostPlatform.isDarwin then gtk3-x11 else gtk3;
   };
 
-  qMasterPassword = qt6Packages.callPackage ../applications/misc/qMasterPassword { };
-
-  qMasterPassword-wayland = qt6Packages.callPackage ../applications/misc/qMasterPassword {
+  qMasterPassword-wayland = qmasterpassword.override {
     x11Support = false;
     waylandSupport = true;
   };
