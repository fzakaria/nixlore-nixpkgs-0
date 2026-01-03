From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/23] minizinc-ide: move to by-name, modernize
Date: Sat, 03 Jan 2026 01:41:54 +0000
Message-ID: <476463.patch.b31c20ab79a4@nixpkgs.nixlore.dev>
In-Reply-To: <476463@nixpkgs.nixlore.dev>
References: <476463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476463/commits/b31c20ab79a4fb0362e8351a5325a21b7328efd5
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minizinc-ide/package.nix | 96 +++++++++++++++++++++++
 pkgs/development/tools/minizinc/ide.nix  | 97 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 pkgs/top-level/all-packages.nix          |  1 -
 4 files changed, 97 insertions(+), 98 deletions(-)
 create mode 100644 pkgs/by-name/mi/minizinc-ide/package.nix
 delete mode 100644 pkgs/development/tools/minizinc/ide.nix

diff --git a/pkgs/by-name/mi/minizinc-ide/package.nix b/pkgs/by-name/mi/minizinc-ide/package.nix
new file mode 100644
index 000000000000..760fab209312
--- /dev/null
+++ b/pkgs/by-name/mi/minizinc-ide/package.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  qt6,
+  minizinc,
+  makeWrapper,
+  copyDesktopItems,
+  makeDesktopItem,
+  imagemagick,
+}:
+
+let
+  executableLoc =
+    if stdenv.hostPlatform.isDarwin then
+      "$out/Applications/MiniZincIDE.app/Contents/MacOS/MiniZincIDE"
+    else
+      "$out/bin/MiniZincIDE";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "minizinc-ide";
+  version = "2.9.5";
+
+  src = fetchFromGitHub {
+    owner = "MiniZinc";
+    repo = "MiniZincIDE";
+    rev = finalAttrs.version;
+    hash = "sha256-VqVcByPBS7UBU/h5NIUltIKA0POAX1dUVgMsn5b9C4w=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    qt6.qmake
+    makeWrapper
+    copyDesktopItems
+    imagemagick
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtwebsockets
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "MiniZincIDE";
+      desktopName = "MiniZincIDE";
+      icon = "minizinc";
+      comment = finalAttrs.meta.description;
+      exec = "MiniZincIDE";
+      type = "Application";
+      terminal = false;
+      categories = [
+        "Science"
+        "Development"
+        "Education"
+      ];
+    })
+  ];
+
+  sourceRoot = "${finalAttrs.src.name}/MiniZincIDE";
+
+  dontWrapQtApps = true;
+
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p $out/Applications
+      mv $out/bin/MiniZincIDE.app $out/Applications/
+    ''
+    + ''
+      wrapProgram ${executableLoc} \
+        --prefix PATH ":" ${lib.makeBinPath [ minizinc ]} \
+        --set QT_QPA_PLATFORM_PLUGIN_PATH "${qt6.qtbase}/lib/qt-6/plugins/platforms"
+
+      for size in 16 24 32 48 64 128 256 512; do
+        mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
+        magick -background none ${finalAttrs.src}/MiniZincIDE/images/mznicon.png -resize "$size"x"$size" $out/share/icons/hicolor/"$size"x"$size"/apps/minizinc.png
+      done
+    '';
+
+  meta = {
+    homepage = "https://www.minizinc.org/";
+    description = "IDE for MiniZinc, a medium-level constraint modelling language";
+    mainProgram = "MiniZincIDE";
+    longDescription = ''
+      MiniZinc is a medium-level constraint modelling
+      language. It is high-level enough to express most
+      constraint problems easily, but low-level enough
+      that it can be mapped onto existing solvers easily and consistently.
+      It is a subset of the higher-level language Zinc.
+    '';
+    license = lib.licenses.mpl20;
+    platforms = lib.platforms.unix;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/development/tools/minizinc/ide.nix b/pkgs/development/tools/minizinc/ide.nix
deleted file mode 100644
index de125700780e..000000000000
--- a/pkgs/development/tools/minizinc/ide.nix
+++ /dev/null
@@ -1,97 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  qtbase,
-  qmake,
-  qtwebsockets,
-  minizinc,
-  makeWrapper,
-  copyDesktopItems,
-  makeDesktopItem,
-  imagemagick,
-}:
-
-let
-  executableLoc =
-    if stdenv.hostPlatform.isDarwin then
-      "$out/Applications/MiniZincIDE.app/Contents/MacOS/MiniZincIDE"
-    else
-      "$out/bin/MiniZincIDE";
-in
-stdenv.mkDerivation rec {
-  pname = "minizinc-ide";
-  version = "2.9.5";
-
-  src = fetchFromGitHub {
-    owner = "MiniZinc";
-    repo = "MiniZincIDE";
-    rev = version;
-    hash = "sha256-VqVcByPBS7UBU/h5NIUltIKA0POAX1dUVgMsn5b9C4w=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    qmake
-    makeWrapper
-    copyDesktopItems
-    imagemagick
-  ];
-  buildInputs = [
-    qtbase
-    qtwebsockets
-  ];
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "MiniZincIDE";
-      desktopName = "MiniZincIDE";
-      icon = "minizinc";
-      comment = meta.description;
-      exec = "MiniZincIDE";
-      type = "Application";
-      terminal = false;
-      categories = [
-        "Science"
-        "Development"
-        "Education"
-      ];
-    })
-  ];
-
-  sourceRoot = "${src.name}/MiniZincIDE";
-
-  dontWrapQtApps = true;
-
-  postInstall =
-    lib.optionalString stdenv.hostPlatform.isDarwin ''
-      mkdir -p $out/Applications
-      mv $out/bin/MiniZincIDE.app $out/Applications/
-    ''
-    + ''
-      wrapProgram ${executableLoc} \
-        --prefix PATH ":" ${lib.makeBinPath [ minizinc ]} \
-        --set QT_QPA_PLATFORM_PLUGIN_PATH "${qtbase}/lib/qt-6/plugins/platforms"
-
-      for size in 16 24 32 48 64 128 256 512; do
-        mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
-        magick -background none ${src}/MiniZincIDE/images/mznicon.png -resize "$size"x"$size" $out/share/icons/hicolor/"$size"x"$size"/apps/minizinc.png
-      done
-    '';
-
-  meta = {
-    homepage = "https://www.minizinc.org/";
-    description = "IDE for MiniZinc, a medium-level constraint modelling language";
-    mainProgram = "MiniZincIDE";
-    longDescription = ''
-      MiniZinc is a medium-level constraint modelling
-      language. It is high-level enough to express most
-      constraint problems easily, but low-level enough
-      that it can be mapped onto existing solvers easily and consistently.
-      It is a subset of the higher-level language Zinc.
-    '';
-    license = lib.licenses.mpl20;
-    platforms = lib.platforms.unix;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5d5b73eb9e32..8228ce183e11 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1196,6 +1196,7 @@ mapAliases {
   minetest-touch = throw "'minetest-touch' has been renamed to/replaced by 'luanti-client'"; # Converted to throw 2025-10-27
   minetestclient = throw "'minetestclient' has been renamed to/replaced by 'luanti-client'"; # Converted to throw 2025-10-27
   minetestserver = throw "'minetestserver' has been renamed to/replaced by 'luanti-server'"; # Converted to throw 2025-10-27
+  minizincide = warnAlias "'minizincide' has been renamed to 'minizinc-ide'" minizinc-ide; # Added 2026-01-03
   minizip2 = throw "'minizip2' has been renamed to/replaced by 'minizip-ng'"; # Converted to throw 2025-10-27
   miru = throw "'miru' has been removed due to lack maintenance"; # Added 2025-08-21
   mlir_16 = throw "mlir_16 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-09
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d232b88e9c88..97bd1be46156 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6098,7 +6098,6 @@ with pkgs;
     );
 
   minizinc = callPackage ../development/tools/minizinc { };
-  minizincide = qt6Packages.callPackage ../development/tools/minizinc/ide.nix { };
 
   mkdocs = with python3Packages; toPythonApplication mkdocs;
 
