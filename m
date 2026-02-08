From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/24] faust-physicalmodeling: rename from faustPhysicalModeling
Date: Sun, 08 Feb 2026 11:06:34 +0000
Message-ID: <488280.patch.deeeff81c813@nixpkgs.nixlore.dev>
In-Reply-To: <488280@nixpkgs.nixlore.dev>
References: <488280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488280/commits/deeeff81c813864a6a6c722b2399611a20cc98a1
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly the upstream doesn't really have a package name for this.
Since it lives in the examples/physicalModeling subfolder of the faust
repo, i chose faust-physicalmodeling as a name that fits the package
naming conventions.
---
 .../fa/faust-physicalmodeling/package.nix     | 66 +++++++++++++++++++
 .../fa/faustPhysicalModeling/package.nix      | 66 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 67 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/by-name/fa/faust-physicalmodeling/package.nix
 delete mode 100644 pkgs/by-name/fa/faustPhysicalModeling/package.nix

diff --git a/pkgs/by-name/fa/faust-physicalmodeling/package.nix b/pkgs/by-name/fa/faust-physicalmodeling/package.nix
new file mode 100644
index 000000000000..80ffaa453b86
--- /dev/null
+++ b/pkgs/by-name/fa/faust-physicalmodeling/package.nix
@@ -0,0 +1,66 @@
+{
+  stdenv,
+  lib,
+  bash,
+  fetchFromGitHub,
+  faust2jaqt,
+  faust2lv2,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "faust-physicalmodeling";
+  version = "2.83.1";
+
+  src = fetchFromGitHub {
+    owner = "grame-cncm";
+    repo = "faust";
+    rev = finalAttrs.version;
+    sha256 = "sha256-c1I5ha9QvnC7jKdycAhW/iAzUcEA7NopXAquIS001Y8=";
+  };
+
+  nativeBuildInputs = [
+    faust2jaqt
+    faust2lv2
+  ];
+
+  buildInputs = [
+    bash
+  ];
+
+  dontWrapQtApps = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    cd examples/physicalModeling
+
+    for f in *MIDI.dsp; do
+      faust2jaqt -time -vec -double -midi -nvoices 16 -t 99999 $f
+      faust2lv2  -time -vec -double -gui -nvoices 16 -t 99999 $f
+    done
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/lv2 $out/bin
+    mv *.lv2/ $out/lib/lv2
+    for f in $(find . -executable -type f); do
+      cp $f $out/bin/
+    done
+    patchShebangs --host $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Physical models included with faust compiled as jack standalone and lv2 instruments";
+    homepage = "https://github.com/grame-cncm/faust/tree/master-dev/examples/physicalModeling";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ magnetophon ];
+    # compiles stuff for the build platform, difficult to do properly
+    broken = stdenv.hostPlatform != stdenv.buildPlatform;
+  };
+})
diff --git a/pkgs/by-name/fa/faustPhysicalModeling/package.nix b/pkgs/by-name/fa/faustPhysicalModeling/package.nix
deleted file mode 100644
index eb724acb31fc..000000000000
--- a/pkgs/by-name/fa/faustPhysicalModeling/package.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  stdenv,
-  lib,
-  bash,
-  fetchFromGitHub,
-  faust2jaqt,
-  faust2lv2,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "faustPhysicalModeling";
-  version = "2.83.1";
-
-  src = fetchFromGitHub {
-    owner = "grame-cncm";
-    repo = "faust";
-    rev = finalAttrs.version;
-    sha256 = "sha256-c1I5ha9QvnC7jKdycAhW/iAzUcEA7NopXAquIS001Y8=";
-  };
-
-  nativeBuildInputs = [
-    faust2jaqt
-    faust2lv2
-  ];
-
-  buildInputs = [
-    bash
-  ];
-
-  dontWrapQtApps = true;
-
-  buildPhase = ''
-    runHook preBuild
-
-    cd examples/physicalModeling
-
-    for f in *MIDI.dsp; do
-      faust2jaqt -time -vec -double -midi -nvoices 16 -t 99999 $f
-      faust2lv2  -time -vec -double -gui -nvoices 16 -t 99999 $f
-    done
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/lib/lv2 $out/bin
-    mv *.lv2/ $out/lib/lv2
-    for f in $(find . -executable -type f); do
-      cp $f $out/bin/
-    done
-    patchShebangs --host $out/bin
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Physical models included with faust compiled as jack standalone and lv2 instruments";
-    homepage = "https://github.com/grame-cncm/faust/tree/master-dev/examples/physicalModeling";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ magnetophon ];
-    # compiles stuff for the build platform, difficult to do properly
-    broken = stdenv.hostPlatform != stdenv.buildPlatform;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1b9fecf2ac7b..535061b8e00b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -653,6 +653,7 @@ mapAliases {
   fast-cli = throw "'fast-cli' has been removed because it was unmaintainable in nixpkgs"; # Added 2025-11-17
   fastJson = libfastjson; # Added 2026-02-08
   fastnlo_toolkit = throw "'fastnlo_toolkit' has been renamed to/replaced by 'fastnlo-toolkit'"; # Converted to throw 2025-10-27
+  faustPhysicalModeling = faust-physicalmodeling; # Added 2026-02-08
   faustStk = throw "'faustStk' has been renamed to/replaced by 'faustPhysicalModeling'"; # Converted to throw 2025-10-27
   fbjni = throw "fbjni has been removed, as it was broken"; # Added 2025-08-25
   fcitx5-catppuccin = throw "'fcitx5-catppuccin' has been renamed to/replaced by 'catppuccin-fcitx5'"; # Converted to throw 2025-10-27
