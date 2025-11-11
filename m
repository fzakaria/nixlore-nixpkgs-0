From: "SandWood Jones" <sandwoodjones@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nifskope: install mime type files
Date: Tue, 11 Nov 2025 16:52:59 +0000
Message-ID: <460706.patch.c1591e6ec310@nixpkgs.nixlore.dev>
In-Reply-To: <460706@nixpkgs.nixlore.dev>
References: <460706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460706/commits/c1591e6ec310917bc7079d14aab10d25fb4df753
X-GitHub-Login: SandWoodJones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/nifskope/default.nix      |  5 +-
 pkgs/tools/graphics/nifskope/mime-types.patch | 58 +++++++++++++++++++
 2 files changed, 62 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/graphics/nifskope/mime-types.patch

diff --git a/pkgs/tools/graphics/nifskope/default.nix b/pkgs/tools/graphics/nifskope/default.nix
index 107f544eb9ce..c475b706a7a9 100644
--- a/pkgs/tools/graphics/nifskope/default.nix
+++ b/pkgs/tools/graphics/nifskope/default.nix
@@ -21,6 +21,8 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
+  patches = [ ./mime-types.patch ];
+
   buildInputs = [
     qtbase
     qttools
@@ -43,13 +45,14 @@ stdenv.mkDerivation rec {
     runHook preInstall
 
     d=$out/share/nifskope
-    mkdir -p $out/bin $out/share/applications $out/share/pixmaps $d/{shaders,lang}
+    mkdir -p $out/bin $out/share/applications $out/share/pixmaps $out/share/mime/packages $d/{shaders,lang}
     cp release/NifSkope $out/bin/
     cp ./res/nifskope.png $out/share/pixmaps/
     cp release/{nif.xml,kfm.xml,style.qss} $d/
     cp res/shaders/* $d/shaders/
     cp ./res/lang/*.ts ./res/lang/*.tm $d/lang/
     cp ./install/linux-install/nifskope.desktop $out/share/applications
+    cp ./install/linux-install/*.xml $out/share/mime/packages
 
     substituteInPlace $out/share/applications/nifskope.desktop \
       --replace 'Exec=nifskope' "Exec=$out/bin/NifSkope" \
diff --git a/pkgs/tools/graphics/nifskope/mime-types.patch b/pkgs/tools/graphics/nifskope/mime-types.patch
new file mode 100644
index 000000000000..e5e6bdaa6c26
--- /dev/null
+++ b/pkgs/tools/graphics/nifskope/mime-types.patch
@@ -0,0 +1,58 @@
+diff --git a/install/linux-install/vnd.gamebryo-kf.xml b/install/linux-install/vnd.gamebryo-kf.xml
+index 289c6fd4..e1adc689 100644
+--- a/install/linux-install/vnd.gamebryo-kf.xml
++++ b/install/linux-install/vnd.gamebryo-kf.xml
+@@ -1,6 +1,8 @@
+-<?xml version="1.0"?>
+-<mime-type xmlns="http://www.freedesktop.org/standards/shared-mime-info" type="application/vnd.gamebryo-kf">  
+-  <comment>Gamebryo game engine animation</comment>
+-  <glob-deleteall/>
+-  <glob pattern="*.kf"/>
+-</mime-type>
++<?xml version="1.0" encoding="UTF-8"?>
++<mime-info xmlns="http://www.freedesktop.org/standards/shared-mime-info">
++    <mime-type type="application/vnd.gamebryo-kf">
++        <comment>Gamebryo game engine animation</comment>
++        <glob-deleteall/>
++        <glob pattern="*.kf"/>
++    </mime-type>
++</mime-info>
+diff --git a/install/linux-install/vnd.gamebryo-kfm.xml b/install/linux-install/vnd.gamebryo-kfm.xml
+index 0ef06db4..00537bca 100644
+--- a/install/linux-install/vnd.gamebryo-kfm.xml
++++ b/install/linux-install/vnd.gamebryo-kfm.xml
+@@ -1,6 +1,8 @@
+-<?xml version="1.0"?>
+-<mime-type xmlns="http://www.freedesktop.org/standards/shared-mime-info" type="application/vnd.gamebryo-kfm">  
+-  <comment>Gamebryo (NetImmerse) game engine animation</comment>
+-  <glob-deleteall/>
+-  <glob pattern="*.kfm"/>
+-</mime-type>
++<?xml version="1.0" encoding="UTF-8"?>
++<mime-info xmlns="http://www.freedesktop.org/standards/shared-mime-info">
++    <mime-type type="application/vnd.gamebryo-kfm">
++        <comment>Gamebryo (NetImmerse) game engine animation</comment>
++        <glob-deleteall/>
++        <glob pattern="*.kfm"/>
++    </mime-type>
++</mime-info>
+diff --git a/install/linux-install/vnd.gamebryo-nif.xml b/install/linux-install/vnd.gamebryo-nif.xml
+index 93db6eaa..b9655b80 100644
+--- a/install/linux-install/vnd.gamebryo-nif.xml
++++ b/install/linux-install/vnd.gamebryo-nif.xml
+@@ -1,6 +1,8 @@
+-<?xml version="1.0"?>
+-<mime-type xmlns="http://www.freedesktop.org/standards/shared-mime-info" type="application/vnd.gamebryo-nif">  
+-  <comment>Gamebryo (NetImmerse) game engine mesh</comment>
+-  <glob-deleteall/>
+-  <glob pattern="*.nif"/>
+-</mime-type>
++<?xml version="1.0" encoding="UTF-8"?>
++<mime-info xmlns="http://www.freedesktop.org/standards/shared-mime-info">
++    <mime-type type="application/vnd.gamebryo-nif">
++        <comment>Gamebryo (NetImmerse) game engine mesh</comment>
++        <glob-deleteall/>
++        <glob pattern="*.nif"/>
++    </mime-type>
++</mime-info>
+
