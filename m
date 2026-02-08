From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moospace: rename from mooSpace
Date: Sun, 08 Feb 2026 21:03:16 +0000
Message-ID: <488472.patch.420e0d1154d1@nixpkgs.nixlore.dev>
In-Reply-To: <488472@nixpkgs.nixlore.dev>
References: <488472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488472/commits/420e0d1154d13e6daddd1398628cddeb821e7c2a
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rename to lowercase to fit package naming conventions
---
 pkgs/by-name/mo/mooSpace/package.nix | 48 ----------------------------
 pkgs/by-name/mo/moospace/package.nix | 48 ++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix           |  1 +
 3 files changed, 49 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/by-name/mo/mooSpace/package.nix
 create mode 100644 pkgs/by-name/mo/moospace/package.nix

diff --git a/pkgs/by-name/mo/mooSpace/package.nix b/pkgs/by-name/mo/mooSpace/package.nix
deleted file mode 100644
index 1d2742eac093..000000000000
--- a/pkgs/by-name/mo/mooSpace/package.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  faust2jaqt,
-  faust2lv2,
-}:
-stdenv.mkDerivation {
-  pname = "mooSpace";
-  version = "0-unstable-2020-06-10";
-
-  src = fetchFromGitHub {
-    owner = "modularev";
-    repo = "mooSpace";
-    rev = "e5440407ea6ef9f7fcca838383b2b9a388c22874";
-    sha256 = "10vsbddf6d7i06040850v8xkmqh3bqawczs29kfgakair809wqxl";
-  };
-
-  buildInputs = [
-    faust2jaqt
-    faust2lv2
-  ];
-
-  patchPhase = "mv mooSpace_faust.dsp mooSpace.dsp";
-
-  dontWrapQtApps = true;
-
-  buildPhase = ''
-    faust2jaqt -time -vec -t 0 mooSpace.dsp
-    faust2lv2  -time -vec -t 0 -gui mooSpace.dsp
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    for f in $(find . -executable -type f); do
-      cp $f $out/bin/
-    done
-    mkdir -p $out/lib/lv2
-    cp -r mooSpace.lv2 $out/lib/lv2
-  '';
-
-  meta = {
-    description = "Variable reverb audio effect, jack and lv2";
-    homepage = "https://github.com/modularev/mooSpace";
-    license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.magnetophon ];
-  };
-}
diff --git a/pkgs/by-name/mo/moospace/package.nix b/pkgs/by-name/mo/moospace/package.nix
new file mode 100644
index 000000000000..b32da0adfd16
--- /dev/null
+++ b/pkgs/by-name/mo/moospace/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  faust2jaqt,
+  faust2lv2,
+}:
+stdenv.mkDerivation {
+  pname = "moospace";
+  version = "0-unstable-2020-06-10";
+
+  src = fetchFromGitHub {
+    owner = "modularev";
+    repo = "mooSpace";
+    rev = "e5440407ea6ef9f7fcca838383b2b9a388c22874";
+    sha256 = "10vsbddf6d7i06040850v8xkmqh3bqawczs29kfgakair809wqxl";
+  };
+
+  buildInputs = [
+    faust2jaqt
+    faust2lv2
+  ];
+
+  patchPhase = "mv mooSpace_faust.dsp mooSpace.dsp";
+
+  dontWrapQtApps = true;
+
+  buildPhase = ''
+    faust2jaqt -time -vec -t 0 mooSpace.dsp
+    faust2lv2  -time -vec -t 0 -gui mooSpace.dsp
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    for f in $(find . -executable -type f); do
+      cp $f $out/bin/
+    done
+    mkdir -p $out/lib/lv2
+    cp -r mooSpace.lv2 $out/lib/lv2
+  '';
+
+  meta = {
+    description = "Variable reverb audio effect, jack and lv2";
+    homepage = "https://github.com/modularev/mooSpace";
+    license = lib.licenses.gpl3;
+    maintainers = [ lib.maintainers.magnetophon ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 45239bd1f633..1b126fad7588 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1270,6 +1270,7 @@ mapAliases {
   mono5 = mono6; # Added 2025-08-25
   mono-addins = throw "mono-addins has been removed due to its dependency on the removed mono4. Consider alternative frameworks or migrate to newer .NET technologies."; # Added 2025-08-25
   monotoneViz = throw "monotoneViz was removed because it relies on a broken version of graphviz"; # Added 2025-10-19
+  mooSpace = moospace; # Added 2026-02-08
   moralerspace-hwnf = throw "moralerspace-hwnf has been removed, use moralerspace-hw instead."; # Added 2025-08-30
   moralerspace-nf = throw "moralerspace-nf has been removed, use moralerspace instead."; # Added 2025-08-30
   morty = throw "morty has been removed, as searxng removed support for it and it was unmaintained."; # Added 2025-09-26
