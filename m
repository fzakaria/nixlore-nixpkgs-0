From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] ding: migrate to by-name
Date: Sun, 07 Jun 2026 23:08:18 +0000
Message-ID: <529310.patch.8daea9d60e16@nixpkgs.nixlore.dev>
In-Reply-To: <529310@nixpkgs.nixlore.dev>
References: <529310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529310/commits/8daea9d60e160ed20afce545c60b0961b627a065
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ding/default.nix | 84 -------------------------
 pkgs/applications/misc/ding/dict.patch  | 26 --------
 pkgs/by-name/di/ding/dict.patch         | 26 ++++++++
 pkgs/by-name/di/ding/package.nix        | 83 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  5 --
 5 files changed, 109 insertions(+), 115 deletions(-)
 delete mode 100644 pkgs/applications/misc/ding/default.nix
 delete mode 100644 pkgs/applications/misc/ding/dict.patch
 create mode 100644 pkgs/by-name/di/ding/dict.patch
 create mode 100644 pkgs/by-name/di/ding/package.nix

diff --git a/pkgs/applications/misc/ding/default.nix b/pkgs/applications/misc/ding/default.nix
deleted file mode 100644
index 5be85e033846..000000000000
--- a/pkgs/applications/misc/ding/default.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  aspell,
-  aspellDicts_de,
-  aspellDicts_en,
-  buildEnv,
-  fetchurl,
-  fortune,
-  gnugrep,
-  makeWrapper,
-  lib,
-  stdenv,
-  tk,
-  tre,
-}:
-let
-  aspellEnv = buildEnv {
-    name = "env-ding-aspell";
-    paths = [
-      aspell
-      aspellDicts_de
-      aspellDicts_en
-    ];
-  };
-in
-stdenv.mkDerivation rec {
-  pname = "ding";
-  version = "1.9";
-
-  src = fetchurl {
-    url = "https://ftp.tu-chemnitz.de/pub/Local/urz/ding/ding-${version}.tar.gz";
-    sha256 = "sha256-aabIH894WihsBTo1LzIBzIZxxyhRYVxLcHpDQwmwmOU=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [
-    aspellEnv
-    fortune
-    gnugrep
-    tk
-    tre
-  ];
-
-  patches = [ ./dict.patch ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    mkdir -p $out/share/dict
-    mkdir -p $out/share/man/man1
-    mkdir -p $out/share/applications
-    mkdir -p $out/share/icons/hicolor/32x32/apps
-
-    for f in ding ding.1; do
-      sed -i "s@/usr/share@$out/share@g" "$f"
-    done
-
-    sed -i "s@/usr/bin/fortune@fortune@g" ding
-
-    sed -i "s@/usr/bin/ding@$out/bin/ding@g" ding.desktop
-
-    cp -v ding $out/bin/
-    cp -v de-en.txt $out/share/dict/
-    cp -v ding.1 $out/share/man/man1/
-    cp -v ding.png $out/share/icons/hicolor/32x32/apps
-    cp -v ding.desktop $out/share/applications/
-
-    wrapProgram $out/bin/ding --prefix PATH : ${
-      lib.makeBinPath [
-        gnugrep
-        aspellEnv
-        tk
-        fortune
-      ]
-    } --prefix ASPELL_CONF : "\"prefix ${aspellEnv};\""
-  '';
-
-  meta = {
-    description = "Simple and fast dictionary lookup tool";
-    mainProgram = "ding";
-    homepage = "https://www-user.tu-chemnitz.de/~fri/ding/";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux; # homepage says: unix-like except darwin
-    maintainers = [ lib.maintainers.exi ];
-  };
-}
diff --git a/pkgs/applications/misc/ding/dict.patch b/pkgs/applications/misc/ding/dict.patch
deleted file mode 100644
index 70ecea10550e..000000000000
--- a/pkgs/applications/misc/ding/dict.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-Ding persists its settings to $HOME/.dingrc on startup, this sadly includes the path to the dictionary.
-On all other distributions, that would be /usr/share/dict/de-en.txt and would hardly ever change.
-On nixos, this will indeed change on ever update and would break it for all users.
-This just comments out the dictionary path in the .dingrc so the user can still set it if she wants to, but it will not affect normal operations.
---- a/ding
-+++ b/ding
-@@ -899,7 +899,9 @@ if { ! [info exists ding_version]} {
-         }
- 
-         # Change path of default ger-eng.txt when upgrading from version 1.1
--        if {$searchmeth($i,dictfile) == {/usr/dict/ger-eng.txt} &&
-+        if {! [info exists searchmeth($i,dictfile)]} {
-+            set searchmeth($i,dictfile) $default_searchmeth(0,dictfile)
-+        } elseif {$searchmeth($i,dictfile) == {/usr/dict/ger-eng.txt} &&
-             $ding_version == {1.1}} {
-             set searchmeth($i,dictfile) $default_searchmeth(0,dictfile)
-             debug 2 "New path and name of ger-eng.txt configured: $default_searchmeth(0,dictfile)"
-@@ -5065,7 +5067,7 @@ proc saveOptions {} {
-     foreach i $searchmpos {
-         puts $fd "set searchmeth($n,name) {$searchmeth($i,name)}"
-         puts $fd "set searchmeth($n,type) {$searchmeth($i,type)}"
--        puts $fd "set searchmeth($n,dictfile) {$searchmeth($i,dictfile)}"
-+        puts $fd "#set searchmeth($n,dictfile) {$searchmeth($i,dictfile)}"
-         puts $fd "set searchmeth($n,separator) {$searchmeth($i,separator)}"
-         puts $fd "set searchmeth($n,language1) {$searchmeth($i,language1)}"
-         puts $fd "set searchmeth($n,language2) {$searchmeth($i,language2)}"
diff --git a/pkgs/by-name/di/ding/dict.patch b/pkgs/by-name/di/ding/dict.patch
new file mode 100644
index 000000000000..70ecea10550e
--- /dev/null
+++ b/pkgs/by-name/di/ding/dict.patch
@@ -0,0 +1,26 @@
+Ding persists its settings to $HOME/.dingrc on startup, this sadly includes the path to the dictionary.
+On all other distributions, that would be /usr/share/dict/de-en.txt and would hardly ever change.
+On nixos, this will indeed change on ever update and would break it for all users.
+This just comments out the dictionary path in the .dingrc so the user can still set it if she wants to, but it will not affect normal operations.
+--- a/ding
++++ b/ding
+@@ -899,7 +899,9 @@ if { ! [info exists ding_version]} {
+         }
+ 
+         # Change path of default ger-eng.txt when upgrading from version 1.1
+-        if {$searchmeth($i,dictfile) == {/usr/dict/ger-eng.txt} &&
++        if {! [info exists searchmeth($i,dictfile)]} {
++            set searchmeth($i,dictfile) $default_searchmeth(0,dictfile)
++        } elseif {$searchmeth($i,dictfile) == {/usr/dict/ger-eng.txt} &&
+             $ding_version == {1.1}} {
+             set searchmeth($i,dictfile) $default_searchmeth(0,dictfile)
+             debug 2 "New path and name of ger-eng.txt configured: $default_searchmeth(0,dictfile)"
+@@ -5065,7 +5067,7 @@ proc saveOptions {} {
+     foreach i $searchmpos {
+         puts $fd "set searchmeth($n,name) {$searchmeth($i,name)}"
+         puts $fd "set searchmeth($n,type) {$searchmeth($i,type)}"
+-        puts $fd "set searchmeth($n,dictfile) {$searchmeth($i,dictfile)}"
++        puts $fd "#set searchmeth($n,dictfile) {$searchmeth($i,dictfile)}"
+         puts $fd "set searchmeth($n,separator) {$searchmeth($i,separator)}"
+         puts $fd "set searchmeth($n,language1) {$searchmeth($i,language1)}"
+         puts $fd "set searchmeth($n,language2) {$searchmeth($i,language2)}"
diff --git a/pkgs/by-name/di/ding/package.nix b/pkgs/by-name/di/ding/package.nix
new file mode 100644
index 000000000000..fb870dce115a
--- /dev/null
+++ b/pkgs/by-name/di/ding/package.nix
@@ -0,0 +1,83 @@
+{
+  aspell,
+  aspellDicts,
+  buildEnv,
+  fetchurl,
+  fortune,
+  gnugrep,
+  makeWrapper,
+  lib,
+  stdenv,
+  tk,
+  tre,
+}:
+let
+  aspellEnv = buildEnv {
+    name = "env-ding-aspell";
+    paths = [
+      aspell
+      aspellDicts.de
+      aspellDicts.en
+    ];
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ding";
+  version = "1.9";
+
+  src = fetchurl {
+    url = "https://ftp.tu-chemnitz.de/pub/Local/urz/ding/ding-${finalAttrs.version}.tar.gz";
+    hash = "sha256-aabIH894WihsBTo1LzIBzIZxxyhRYVxLcHpDQwmwmOU=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [
+    aspellEnv
+    fortune
+    gnugrep
+    tk
+    tre
+  ];
+
+  patches = [ ./dict.patch ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/share/dict
+    mkdir -p $out/share/man/man1
+    mkdir -p $out/share/applications
+    mkdir -p $out/share/icons/hicolor/32x32/apps
+
+    for f in ding ding.1; do
+      sed -i "s@/usr/share@$out/share@g" "$f"
+    done
+
+    sed -i "s@/usr/bin/fortune@fortune@g" ding
+
+    sed -i "s@/usr/bin/ding@$out/bin/ding@g" ding.desktop
+
+    cp -v ding $out/bin/
+    cp -v de-en.txt $out/share/dict/
+    cp -v ding.1 $out/share/man/man1/
+    cp -v ding.png $out/share/icons/hicolor/32x32/apps
+    cp -v ding.desktop $out/share/applications/
+
+    wrapProgram $out/bin/ding --prefix PATH : ${
+      lib.makeBinPath [
+        gnugrep
+        aspellEnv
+        tk
+        fortune
+      ]
+    } --prefix ASPELL_CONF : "\"prefix ${aspellEnv};\""
+  '';
+
+  meta = {
+    description = "Simple and fast dictionary lookup tool";
+    mainProgram = "ding";
+    homepage = "https://www-user.tu-chemnitz.de/~fri/ding/";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux; # homepage says: unix-like except darwin
+    maintainers = [ lib.maintainers.exi ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e5b183bf0ad0..4757e55b295c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1630,11 +1630,6 @@ with pkgs;
     inherit (haskellPackages) ghcWithPackages diagrams-builder;
   };
 
-  ding = callPackage ../applications/misc/ding {
-    aspellDicts_de = aspellDicts.de;
-    aspellDicts_en = aspellDicts.en;
-  };
-
   discourse = callPackage ../servers/web-apps/discourse { };
 
   discourseAllPlugins = discourse.override {
