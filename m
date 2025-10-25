From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iaito: 6.0.0 -> 6.0.4
Date: Sat, 25 Oct 2025 18:35:26 +0000
Message-ID: <455606.patch.71946749e654@nixpkgs.nixlore.dev>
In-Reply-To: <455606@nixpkgs.nixlore.dev>
References: <455606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455606/commits/71946749e6543f946ce983b640792c770b60a494
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ia/iaito/package.nix     |  95 ++++++++++++++++++++++++
 pkgs/tools/security/iaito/default.nix | 101 --------------------------
 pkgs/top-level/all-packages.nix       |   2 -
 3 files changed, 95 insertions(+), 103 deletions(-)
 create mode 100644 pkgs/by-name/ia/iaito/package.nix
 delete mode 100644 pkgs/tools/security/iaito/default.nix

diff --git a/pkgs/by-name/ia/iaito/package.nix b/pkgs/by-name/ia/iaito/package.nix
new file mode 100644
index 000000000000..8eb467c7aca3
--- /dev/null
+++ b/pkgs/by-name/ia/iaito/package.nix
@@ -0,0 +1,95 @@
+{
+  fetchFromGitHub,
+  lib,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  qt6Packages,
+  radare2,
+  stdenv,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "iaito";
+  version = "6.0.4";
+
+  srcs = [
+    (fetchFromGitHub {
+      owner = "radareorg";
+      repo = "iaito";
+      tag = finalAttrs.version;
+      hash = "sha256-99SuUTwHcpyJ5V9Cnanm6ylH3NVgyk3TmDoaFVwFE4E=";
+      name = "main";
+    })
+    (fetchFromGitHub {
+      owner = "radareorg";
+      repo = "iaito-translations";
+      rev = "e66b3a962a7fc7dfd730764180011ecffbb206bf";
+      hash = "sha256-6NRTZ/ydypsB5TwbivvwOH9TEMAff/LH69hCXTvMPp8=";
+      name = "translations";
+    })
+  ];
+  sourceRoot = "main/src";
+
+  postUnpack = ''
+    chmod -R u+w translations
+  '';
+
+  postPatch = ''
+    substituteInPlace common/ResourcePaths.cpp \
+      --replace-fail "/app/share/iaito/translations" "$out/share/iaito/translations"
+  '';
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    python3
+    qt6Packages.qttools
+    qt6Packages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6Packages.qtbase
+    radare2
+  ];
+
+  mesonFlags = [
+    "-Dwith_qt6=true"
+  ];
+
+  postBuild = ''
+    pushd ../../../translations
+    make build -j $NIX_BUILD_CORES PREFIX=$out
+    popd
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -m755 -Dt $out/bin iaito
+    install -m644 -Dt $out/share/metainfo ../org.radare.iaito.appdata.xml
+    install -m644 -Dt $out/share/applications ../org.radare.iaito.desktop
+    install -m644 -Dt $out/share/pixmaps ../img/org.radare.iaito.svg
+
+    pushd ../../../translations
+    make install -j$NIX_BUILD_CORES PREFIX=$out
+    popd
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Official radare2 GUI";
+    longDescription = ''
+      iaito is the official graphical interface for radare2, a libre reverse
+      engineering framework.
+    '';
+    homepage = "https://radare.org/n/iaito.html";
+    changelog = "https://github.com/radareorg/iaito/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.azahi ];
+    platforms = lib.platforms.linux;
+    mainProgram = "iaito";
+  };
+})
diff --git a/pkgs/tools/security/iaito/default.nix b/pkgs/tools/security/iaito/default.nix
deleted file mode 100644
index c4fbb6987fc4..000000000000
--- a/pkgs/tools/security/iaito/default.nix
+++ /dev/null
@@ -1,101 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  python3,
-  qtbase,
-  qttools,
-  radare2,
-  wrapQtAppsHook,
-}:
-
-let
-  pname = "iaito";
-  version = "6.0.0";
-
-  main_src = fetchFromGitHub rec {
-    owner = "radareorg";
-    repo = pname;
-    tag = version;
-    hash = "sha256-bwGKHc2jlf1C/25CEoDUCLr6zOhAJES7+PvcGVyO8To=";
-    name = repo;
-  };
-
-  translations_src = fetchFromGitHub rec {
-    owner = "radareorg";
-    repo = "iaito-translations";
-    rev = "e66b3a962a7fc7dfd730764180011ecffbb206bf";
-    hash = "sha256-6NRTZ/ydypsB5TwbivvwOH9TEMAff/LH69hCXTvMPp8=";
-    name = repo;
-  };
-in
-stdenv.mkDerivation (finalAttrs: {
-  inherit pname version;
-
-  srcs = [
-    main_src
-    translations_src
-  ];
-  sourceRoot = "${main_src.name}/src";
-
-  postUnpack = ''
-    chmod -R u+w ${translations_src.name}
-  '';
-
-  postPatch = ''
-    substituteInPlace common/ResourcePaths.cpp \
-      --replace "/app/share/iaito/translations" "$out/share/iaito/translations"
-  '';
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    python3
-    qttools
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-    radare2
-  ];
-
-  postBuild = ''
-    pushd ../../../${translations_src.name}
-    make build -j$NIX_BUILD_CORES PREFIX=$out
-    popd
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -m755 -Dt $out/bin iaito
-    install -m644 -Dt $out/share/metainfo ../org.radare.iaito.appdata.xml
-    install -m644 -Dt $out/share/applications ../org.radare.iaito.desktop
-    install -m644 -Dt $out/share/pixmaps ../img/org.radare.iaito.svg
-
-    pushd ../../../${translations_src.name}
-    make install -j$NIX_BUILD_CORES PREFIX=$out
-    popd
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Official Qt frontend of radare2";
-    longDescription = ''
-      iaito is the official graphical interface for radare2, a libre reverse
-      engineering framework.
-    '';
-    homepage = "https://radare.org/n/iaito.html";
-    changelog = "https://github.com/radareorg/iaito/releases/tag/${finalAttrs.version}";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ azahi ];
-    mainProgram = "iaito";
-    platforms = platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e474e7028100..97f3d630db99 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3052,8 +3052,6 @@ with pkgs;
 
   hyphenDicts = recurseIntoAttrs (callPackages ../development/libraries/hyphen/dictionaries.nix { });
 
-  iaito = libsForQt5.callPackage ../tools/security/iaito { };
-
   icemon = libsForQt5.callPackage ../applications/networking/icemon { };
 
   icepeak = haskell.lib.compose.justStaticExecutables haskellPackages.icepeak;
