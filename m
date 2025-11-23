From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ant-bloody-theme: move to pkgs/by-name
Date: Sun, 23 Nov 2025 19:24:26 +0000
Message-ID: <464354.patch.4a0c0f08ceb4@nixpkgs.nixlore.dev>
In-Reply-To: <464354@nixpkgs.nixlore.dev>
References: <464354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464354/commits/4a0c0f08ceb4d08d0a4798e26185fa9380a5a55f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ant-bloody-theme/package.nix | 39 ++++++++++++++++++++
 pkgs/data/themes/ant-theme/ant-bloody.nix    | 39 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 39 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/an/ant-bloody-theme/package.nix
 delete mode 100644 pkgs/data/themes/ant-theme/ant-bloody.nix

diff --git a/pkgs/by-name/an/ant-bloody-theme/package.nix b/pkgs/by-name/an/ant-bloody-theme/package.nix
new file mode 100644
index 000000000000..66380c9536a8
--- /dev/null
+++ b/pkgs/by-name/an/ant-bloody-theme/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gtk-engine-murrine,
+}:
+
+let
+  themeName = "Ant-Bloody";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ant-bloody-theme";
+  version = "1.3.0";
+
+  src = fetchurl {
+    url = "https://github.com/EliverLara/${themeName}/releases/download/v${finalAttrs.version}/${themeName}.tar";
+    hash = "sha256-Gv1ibTN+RkHQ0QjUEgvanVOm1j2G5w1PkLjKXycoP2c=";
+  };
+
+  propagatedUserEnvPkgs = [
+    gtk-engine-murrine
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/themes/${themeName}
+    cp -a * $out/share/themes/${themeName}
+    rm -r $out/share/themes/${themeName}/{Art,LICENSE,README.md,gtk-2.0/render-assets.sh}
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Bloody variant of the Ant theme";
+    homepage = "https://github.com/EliverLara/${themeName}";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ alexarice ];
+  };
+})
diff --git a/pkgs/data/themes/ant-theme/ant-bloody.nix b/pkgs/data/themes/ant-theme/ant-bloody.nix
deleted file mode 100644
index b00455b79a67..000000000000
--- a/pkgs/data/themes/ant-theme/ant-bloody.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gtk-engine-murrine,
-}:
-
-let
-  themeName = "Ant-Bloody";
-in
-stdenv.mkDerivation rec {
-  pname = "ant-bloody-theme";
-  version = "1.3.0";
-
-  src = fetchurl {
-    url = "https://github.com/EliverLara/${themeName}/releases/download/v${version}/${themeName}.tar";
-    sha256 = "0rrz50kmzjmqj17hvrw67pbaclwxv85i5m08s7842iky6dnn5z8s";
-  };
-
-  propagatedUserEnvPkgs = [
-    gtk-engine-murrine
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/share/themes/${themeName}
-    cp -a * $out/share/themes/${themeName}
-    rm -r $out/share/themes/${themeName}/{Art,LICENSE,README.md,gtk-2.0/render-assets.sh}
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Bloody variant of the Ant theme";
-    homepage = "https://github.com/EliverLara/${themeName}";
-    license = licenses.gpl3;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ alexarice ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1f39aafa4644..35b3ac1278d1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10337,8 +10337,6 @@ with pkgs;
 
   andromeda-gtk-theme = libsForQt5.callPackage ../data/themes/andromeda-gtk-theme { };
 
-  ant-bloody-theme = callPackage ../data/themes/ant-theme/ant-bloody.nix { };
-
   ant-nebula-theme = callPackage ../data/themes/ant-theme/ant-nebula.nix { };
 
   bibata-cursors-translucent = callPackage ../data/icons/bibata-cursors/translucent.nix { };
