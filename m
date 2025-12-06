From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] andromeda-gtk-theme: move to by-name/
Date: Sat, 06 Dec 2025 02:25:46 +0000
Message-ID: <468303.patch.3bb5bf3ef898@nixpkgs.nixlore.dev>
In-Reply-To: <468303@nixpkgs.nixlore.dev>
References: <468303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468303/commits/3bb5bf3ef898d7e333d70886a541f698575a7277
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../an/andromeda-gtk-theme/package.nix        | 69 +++++++++++++++++++
 .../themes/andromeda-gtk-theme/default.nix    | 69 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 69 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/by-name/an/andromeda-gtk-theme/package.nix
 delete mode 100644 pkgs/data/themes/andromeda-gtk-theme/default.nix

diff --git a/pkgs/by-name/an/andromeda-gtk-theme/package.nix b/pkgs/by-name/an/andromeda-gtk-theme/package.nix
new file mode 100644
index 000000000000..281c0eee0b57
--- /dev/null
+++ b/pkgs/by-name/an/andromeda-gtk-theme/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  gtk-engine-murrine,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "andromeda-gtk-theme";
+  version = "0-unstable-2024-06-24";
+
+  srcs = [
+    (fetchFromGitHub {
+      owner = "EliverLara";
+      repo = "Andromeda-gtk";
+      rev = "1d86d5cab146a1841bfe2e5c4f0a109b315cfd98";
+      hash = "sha256-YzmNo7WZjF/BLKgT2wJXk0ms8bb5AydFcfPzFmRrhkU=";
+      name = "Andromeda";
+    })
+
+    (fetchFromGitHub {
+      owner = "EliverLara";
+      repo = "Andromeda-gtk";
+      rev = "7b0f5508269695054306eec10bd56ef5598ddf4a";
+      hash = "sha256-Bi5G3zs1bFYbOf74864eZHPUIJvBbByQNtDfqkNUSxo=";
+      name = "Andromeda-standard-buttons";
+    })
+  ];
+
+  sourceRoot = ".";
+
+  propagatedUserEnvPkgs = [
+    gtk-engine-murrine
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/themes
+    cp -a Andromeda* $out/share/themes
+
+    # remove uneeded files, which are not distributed in https://www.gnome-look.org/p/2039961/
+    rm -rf $out/share/themes/*/.gitignore
+    rm -rf $out/share/themes/*/Art
+    rm -rf $out/share/themes/*/LICENSE
+    rm -rf $out/share/themes/*/README.md
+    rm -rf $out/share/themes/*/{package.json,package-lock.json,Gulpfile.js}
+    rm -rf $out/share/themes/*/src
+    rm -rf $out/share/themes/*/cinnamon/*.scss
+    rm -rf $out/share/themes/*/gnome-shell/{earlier-versions,extensions,*.scss}
+    rm -rf $out/share/themes/*/gtk-2.0/{assets.svg,assets.txt,links.fish,render-assets.sh}
+    rm -rf $out/share/themes/*/gtk-3.0/{apps,widgets,*.scss}
+    rm -rf $out/share/themes/*/gtk-4.0/{apps,widgets,*.scss}
+    rm -rf $out/share/themes/*/xfwm4/{assets,render_assets.fish}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Elegant dark theme for gnome, mate, budgie, cinnamon, xfce";
+    homepage = "https://github.com/EliverLara/Andromeda-gtk";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      jakedevs
+      romildo
+    ];
+  };
+}
diff --git a/pkgs/data/themes/andromeda-gtk-theme/default.nix b/pkgs/data/themes/andromeda-gtk-theme/default.nix
deleted file mode 100644
index da49e70adeba..000000000000
--- a/pkgs/data/themes/andromeda-gtk-theme/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  gtk-engine-murrine,
-}:
-
-stdenvNoCC.mkDerivation {
-  pname = "andromeda-gtk-theme";
-  version = "0-unstable-2024-06-24";
-
-  srcs = [
-    (fetchFromGitHub {
-      owner = "EliverLara";
-      repo = "Andromeda-gtk";
-      rev = "1d86d5cab146a1841bfe2e5c4f0a109b315cfd98";
-      hash = "sha256-YzmNo7WZjF/BLKgT2wJXk0ms8bb5AydFcfPzFmRrhkU=";
-      name = "Andromeda";
-    })
-
-    (fetchFromGitHub {
-      owner = "EliverLara";
-      repo = "Andromeda-gtk";
-      rev = "7b0f5508269695054306eec10bd56ef5598ddf4a";
-      hash = "sha256-Bi5G3zs1bFYbOf74864eZHPUIJvBbByQNtDfqkNUSxo=";
-      name = "Andromeda-standard-buttons";
-    })
-  ];
-
-  sourceRoot = ".";
-
-  propagatedUserEnvPkgs = [
-    gtk-engine-murrine
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/themes
-    cp -a Andromeda* $out/share/themes
-
-    # remove uneeded files, which are not distributed in https://www.gnome-look.org/p/2039961/
-    rm -rf $out/share/themes/*/.gitignore
-    rm -rf $out/share/themes/*/Art
-    rm -rf $out/share/themes/*/LICENSE
-    rm -rf $out/share/themes/*/README.md
-    rm -rf $out/share/themes/*/{package.json,package-lock.json,Gulpfile.js}
-    rm -rf $out/share/themes/*/src
-    rm -rf $out/share/themes/*/cinnamon/*.scss
-    rm -rf $out/share/themes/*/gnome-shell/{earlier-versions,extensions,*.scss}
-    rm -rf $out/share/themes/*/gtk-2.0/{assets.svg,assets.txt,links.fish,render-assets.sh}
-    rm -rf $out/share/themes/*/gtk-3.0/{apps,widgets,*.scss}
-    rm -rf $out/share/themes/*/gtk-4.0/{apps,widgets,*.scss}
-    rm -rf $out/share/themes/*/xfwm4/{assets,render_assets.fish}
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Elegant dark theme for gnome, mate, budgie, cinnamon, xfce";
-    homepage = "https://github.com/EliverLara/Andromeda-gtk";
-    license = licenses.gpl3Only;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
-      jakedevs
-      romildo
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2798ca448750..a98358def538 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10286,8 +10286,6 @@ with pkgs;
 
   androguard = with python3.pkgs; toPythonApplication androguard;
 
-  andromeda-gtk-theme = libsForQt5.callPackage ../data/themes/andromeda-gtk-theme { };
-
   dejavu_fonts = lowPrio (callPackage ../data/fonts/dejavu-fonts { });
 
   # solve collision for nix-env before https://github.com/NixOS/nix/pull/815
