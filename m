From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ant-nebula-theme: move to pkgs/by-name
Date: Sun, 23 Nov 2025 19:24:27 +0000
Message-ID: <464354.patch.fd16bd530dc4@nixpkgs.nixlore.dev>
In-Reply-To: <464354@nixpkgs.nixlore.dev>
References: <464354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464354/commits/fd16bd530dc420d305c3ad7ed98deec126113852
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ant-nebula-theme/package.nix | 39 ++++++++++++++++++++
 pkgs/data/themes/ant-theme/ant-nebula.nix    | 39 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 39 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/an/ant-nebula-theme/package.nix
 delete mode 100644 pkgs/data/themes/ant-theme/ant-nebula.nix

diff --git a/pkgs/by-name/an/ant-nebula-theme/package.nix b/pkgs/by-name/an/ant-nebula-theme/package.nix
new file mode 100644
index 000000000000..8e3f0be4b441
--- /dev/null
+++ b/pkgs/by-name/an/ant-nebula-theme/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gtk-engine-murrine,
+}:
+
+let
+  themeName = "Ant-Nebula";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ant-nebula-theme";
+  version = "1.3.0";
+
+  src = fetchurl {
+    url = "https://github.com/EliverLara/${themeName}/releases/download/v${finalAttrs.version}/${themeName}.tar";
+    hash = "sha256-f8lkJrUN8bBuqdMz+7IGJqr2wN5bvHpImfJVe07h7/Y=";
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
+    description = "Nebula variant of the Ant theme";
+    homepage = "https://github.com/EliverLara/${themeName}";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ alexarice ];
+  };
+})
diff --git a/pkgs/data/themes/ant-theme/ant-nebula.nix b/pkgs/data/themes/ant-theme/ant-nebula.nix
deleted file mode 100644
index 3e7a31902cc2..000000000000
--- a/pkgs/data/themes/ant-theme/ant-nebula.nix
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
-  themeName = "Ant-Nebula";
-in
-stdenv.mkDerivation rec {
-  pname = "ant-nebula-theme";
-  version = "1.3.0";
-
-  src = fetchurl {
-    url = "https://github.com/EliverLara/${themeName}/releases/download/v${version}/${themeName}.tar";
-    sha256 = "1xpgw577nmgjk547mg2vvv0gdai60srgncykm5pb1w8dnlk69jbz";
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
-    description = "Nebula variant of the Ant theme";
-    homepage = "https://github.com/EliverLara/${themeName}";
-    license = licenses.gpl3;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ alexarice ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 35b3ac1278d1..13e6e35d8b7a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10337,8 +10337,6 @@ with pkgs;
 
   andromeda-gtk-theme = libsForQt5.callPackage ../data/themes/andromeda-gtk-theme { };
 
-  ant-nebula-theme = callPackage ../data/themes/ant-theme/ant-nebula.nix { };
-
   bibata-cursors-translucent = callPackage ../data/icons/bibata-cursors/translucent.nix { };
 
   dejavu_fonts = lowPrio (callPackage ../data/fonts/dejavu-fonts { });
