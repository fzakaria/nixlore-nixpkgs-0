From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ant-theme: move to pkgs/by-name
Date: Sun, 23 Nov 2025 19:24:25 +0000
Message-ID: <464354.patch.a1fd57edf7d5@nixpkgs.nixlore.dev>
In-Reply-To: <464354@nixpkgs.nixlore.dev>
References: <464354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464354/commits/a1fd57edf7d5c34e2652af6997044321a8e70685
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ant-theme/package.nix | 39 +++++++++++++++++++++++++++
 pkgs/data/themes/ant-theme/ant.nix    | 39 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 --
 3 files changed, 39 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/an/ant-theme/package.nix
 delete mode 100644 pkgs/data/themes/ant-theme/ant.nix

diff --git a/pkgs/by-name/an/ant-theme/package.nix b/pkgs/by-name/an/ant-theme/package.nix
new file mode 100644
index 000000000000..37f41f15c3b8
--- /dev/null
+++ b/pkgs/by-name/an/ant-theme/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gtk-engine-murrine,
+}:
+
+let
+  themeName = "Ant";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ant-theme";
+  version = "1.3.0";
+
+  src = fetchurl {
+    url = "https://github.com/EliverLara/${themeName}/releases/download/v${finalAttrs.version}/${themeName}.tar";
+    hash = "sha256-vx2iwnJIB+JhFaEwZsYTQ0VXV3MCI4AbWexzb9Iu6eQ=";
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
+    description = "Flat and light theme with a modern look";
+    homepage = "https://github.com/EliverLara/${themeName}";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ alexarice ];
+  };
+})
diff --git a/pkgs/data/themes/ant-theme/ant.nix b/pkgs/data/themes/ant-theme/ant.nix
deleted file mode 100644
index e6bc0f848681..000000000000
--- a/pkgs/data/themes/ant-theme/ant.nix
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
-  themeName = "Ant";
-in
-stdenv.mkDerivation rec {
-  pname = "ant-theme";
-  version = "1.3.0";
-
-  src = fetchurl {
-    url = "https://github.com/EliverLara/${themeName}/releases/download/v${version}/${themeName}.tar";
-    sha256 = "1r795v96ywzcb4dq08q2fdbmfia32g36cc512mhy41s8fb1a47dz";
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
-    description = "Flat and light theme with a modern look";
-    homepage = "https://github.com/EliverLara/${themeName}";
-    license = licenses.gpl3;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ alexarice ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15d6f79d95a0..1f39aafa4644 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10337,8 +10337,6 @@ with pkgs;
 
   andromeda-gtk-theme = libsForQt5.callPackage ../data/themes/andromeda-gtk-theme { };
 
-  ant-theme = callPackage ../data/themes/ant-theme/ant.nix { };
-
   ant-bloody-theme = callPackage ../data/themes/ant-theme/ant-bloody.nix { };
 
   ant-nebula-theme = callPackage ../data/themes/ant-theme/ant-nebula.nix { };
