From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cudatext: migrate to by-name
Date: Sat, 11 Apr 2026 10:08:02 +0000
Message-ID: <508925.patch.3d59bfa4a8da@nixpkgs.nixlore.dev>
In-Reply-To: <508925@nixpkgs.nixlore.dev>
References: <508925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508925/commits/3d59bfa4a8da0ef2de0ab472eb859fa3bad23ff1
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/cudatext/default.nix | 146 ------------------
 pkgs/applications/editors/cudatext/deps.json  |  57 -------
 .../editors/cudatext/proc_globdata.patch      |  30 ----
 pkgs/applications/editors/cudatext/update.sh  |  33 ----
 pkgs/by-name/cu/cudatext-gtk/package.nix      |   3 +
 pkgs/by-name/cu/cudatext-qt/package.nix       |   3 +
 pkgs/by-name/cu/cudatext/deps.json            |  57 +++++++
 pkgs/by-name/cu/cudatext/package.nix          | 146 ++++++++++++++++++
 pkgs/by-name/cu/cudatext/proc_globdata.patch  |  30 ++++
 pkgs/by-name/cu/cudatext/update.sh            |  33 ++++
 pkgs/top-level/all-packages.nix               |   4 -
 11 files changed, 272 insertions(+), 270 deletions(-)
 delete mode 100644 pkgs/applications/editors/cudatext/default.nix
 delete mode 100644 pkgs/applications/editors/cudatext/deps.json
 delete mode 100644 pkgs/applications/editors/cudatext/proc_globdata.patch
 delete mode 100755 pkgs/applications/editors/cudatext/update.sh
 create mode 100644 pkgs/by-name/cu/cudatext-gtk/package.nix
 create mode 100644 pkgs/by-name/cu/cudatext-qt/package.nix
 create mode 100644 pkgs/by-name/cu/cudatext/deps.json
 create mode 100644 pkgs/by-name/cu/cudatext/package.nix
 create mode 100644 pkgs/by-name/cu/cudatext/proc_globdata.patch
 create mode 100755 pkgs/by-name/cu/cudatext/update.sh

diff --git a/pkgs/applications/editors/cudatext/default.nix b/pkgs/applications/editors/cudatext/default.nix
deleted file mode 100644
index 21dad5046557..000000000000
--- a/pkgs/applications/editors/cudatext/default.nix
+++ /dev/null
@@ -1,146 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  coreutils,
-  lazarus,
-  fpc,
-  libx11,
-
-  # GTK3
-  harfbuzz,
-  pango,
-  cairo,
-  glib,
-  atk,
-  gtk3,
-  gdk-pixbuf,
-  python3,
-  wrapGAppsHook3,
-
-  # Qt5
-  libsForQt5,
-
-  widgetset ? "qt5",
-  # See https://github.com/Alexey-T/CudaText-lexers
-  additionalLexers ? [ "Nix" ],
-}:
-
-assert builtins.elem widgetset [
-  "gtk3"
-  "qt5"
-];
-
-let
-  deps = lib.mapAttrs (
-    name: spec:
-    fetchFromGitHub {
-      repo = name;
-      inherit (spec) owner rev hash;
-    }
-  ) (lib.importJSON ./deps.json);
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "cudatext";
-  version = "1.234.4.0";
-
-  src = fetchFromGitHub {
-    owner = "Alexey-T";
-    repo = "CudaText";
-    tag = finalAttrs.version;
-    hash = "sha256-eVdV02R1YZ3mdoucEoyp7iKhA30+QJNAqdbnOz2Xjy4=";
-  };
-
-  patches = [ ./proc_globdata.patch ];
-
-  postPatch = ''
-    substituteInPlace app/proc_globdata.pas \
-      --subst-var out \
-      --subst-var-by python3 ${python3}
-    substituteInPlace app/proc_editor_saving.pas \
-      --replace-fail '/bin/cp' "${coreutils}/bin/cp"
-  '';
-
-  nativeBuildInputs = [
-    lazarus
-    fpc
-  ]
-  ++ lib.optional (widgetset == "gtk3") wrapGAppsHook3 # required for FileChooser
-  ++ lib.optional (widgetset == "qt5") libsForQt5.wrapQtAppsHook;
-
-  buildInputs = [
-    libx11
-  ]
-  ++ lib.optionals (widgetset == "gtk3") [
-    harfbuzz
-    pango
-    cairo
-    glib
-    atk
-    gdk-pixbuf
-    gtk3
-  ]
-  ++ lib.optional (widgetset == "qt5") libsForQt5.libqtpas;
-
-  env.NIX_LDFLAGS = toString [
-    "--as-needed"
-    "-rpath"
-    (lib.makeLibraryPath finalAttrs.buildInputs)
-  ];
-
-  buildPhase =
-    lib.concatStringsSep "\n" (
-      lib.mapAttrsToList (name: dep: ''
-        cp -r ${dep} ${name}
-      '') deps
-    )
-    + ''
-      lazbuild --lazarusdir=${lazarus}/share/lazarus --pcp=./lazarus --ws=${widgetset} \
-        bgrabitmap/bgrabitmap/bgrabitmappack.lpk \
-        EncConv/encconv/encconv_package.lpk \
-        ATBinHex-Lazarus/atbinhex/atbinhex_package.lpk \
-        ATFlatControls/atflatcontrols/atflatcontrols_package.lpk \
-        ATSynEdit/atsynedit/atsynedit_package.lpk \
-        ATSynEdit_Cmp/atsynedit_cmp/atsynedit_cmp_package.lpk \
-        EControl/econtrol/econtrol_package.lpk \
-        ATSynEdit_Ex/atsynedit_ex/atsynedit_ex_package.lpk \
-        Python-for-Lazarus/python4lazarus/python4lazarus_package.lpk \
-        Emmet-Pascal/emmet/emmet_package.lpk \
-        app/cudatext.lpi
-    '';
-
-  installPhase = ''
-    install -Dm755 app/cudatext -t $out/bin
-
-    install -dm755 $out/share/cudatext
-    cp -r app/{data,py,settings_default} $out/share/cudatext
-
-    install -Dm644 setup/debfiles/cudatext-512.png -t $out/share/pixmaps
-    install -Dm644 setup/debfiles/cudatext.desktop -t $out/share/applications
-  ''
-  + lib.concatMapStringsSep "\n" (lexer: ''
-    if [ -d "CudaText-lexers/${lexer}" ]; then
-      install -Dm644 CudaText-lexers/${lexer}/*.{cuda-lexmap,lcf} $out/share/cudatext/data/lexlib
-    else
-      echo "${lexer} lexer not found"
-      exit 1
-    fi
-  '') additionalLexers;
-
-  passthru.updateScript = ./update.sh;
-
-  meta = {
-    description = "Cross-platform code editor";
-    longDescription = ''
-      Text/code editor with lite UI. Syntax highlighting for 200+ languages.
-      Config system in JSON files. Multi-carets and multi-selections.
-      Search and replace with RegEx. Extendable by Python plugins and themes.
-    '';
-    homepage = "https://cudatext.github.io/";
-    changelog = "https://cudatext.github.io/history.txt";
-    license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ sikmir ];
-    platforms = lib.platforms.linux;
-    mainProgram = "cudatext";
-  };
-})
diff --git a/pkgs/applications/editors/cudatext/deps.json b/pkgs/applications/editors/cudatext/deps.json
deleted file mode 100644
index f05c521228cf..000000000000
--- a/pkgs/applications/editors/cudatext/deps.json
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  "EncConv": {
-    "owner": "Alexey-T",
-    "rev": "2024.12.15",
-    "hash": "sha256-d57cOh4ucStPxOBYDt8+w1ITpCMbJW69T8mCfgJky3A="
-  },
-  "ATBinHex-Lazarus": {
-    "owner": "Alexey-T",
-    "rev": "2025.09.10",
-    "hash": "sha256-opt0gy2e+cptPWhPaSjWBikVRiAVTxwtIatdvzpc7eY="
-  },
-  "ATFlatControls": {
-    "owner": "Alexey-T",
-    "rev": "2026.05.06",
-    "hash": "sha256-qqFYaY9Bm6yMSlMlO/Uwot2Ix0TsxEb21d7X/zCvTyQ="
-  },
-  "ATSynEdit": {
-    "owner": "Alexey-T",
-    "rev": "2026.05.20",
-    "hash": "sha256-r3DARtsBEXxkC9wBGuIuY6qU9GQcXPeakQsK2P8zXI0="
-  },
-  "ATSynEdit_Cmp": {
-    "owner": "Alexey-T",
-    "rev": "2025.02.15",
-    "hash": "sha256-mCb2112u5cQOsGpJdgJKZnDsAQs5p5+rSINTs4BaQeQ="
-  },
-  "EControl": {
-    "owner": "Alexey-T",
-    "rev": "2026.05.06",
-    "hash": "sha256-G2OSGA5MVaZC/6H0agio6cbUg1iXYEz7YszBoRwcPwI="
-  },
-  "ATSynEdit_Ex": {
-    "owner": "Alexey-T",
-    "rev": "2026.01.19",
-    "hash": "sha256-gfx+2HbssaB1frc8QQh3ua+Z4lEM2JnQtSPNZVusaTM="
-  },
-  "Python-for-Lazarus": {
-    "owner": "Alexey-T",
-    "rev": "2024.10.15",
-    "hash": "sha256-HKo4GRZ91VDRc6AKs+lJYsFvgd+5VQlFY6pkg3gXz/s="
-  },
-  "Emmet-Pascal": {
-    "owner": "Alexey-T",
-    "rev": "2023.12.02",
-    "hash": "sha256-NDYhjmVGiw9UKfOQhXLdJiTaGZeTs8kr2hBujI2s+3E="
-  },
-  "CudaText-lexers": {
-    "owner": "CudaText-addons",
-    "rev": "2026.04.05",
-    "hash": "sha256-LtyfXEaIDjbivuL05E00U8Myy1mQFCzl9LQjiEr4U/E="
-  },
-  "bgrabitmap": {
-    "owner": "bgrabitmap",
-    "rev": "v11.6.6",
-    "hash": "sha256-bA8tvo7Srm5kIZTVWEA2+gjqHab7LByyL/zqdQxeFlA="
-  }
-}
diff --git a/pkgs/applications/editors/cudatext/proc_globdata.patch b/pkgs/applications/editors/cudatext/proc_globdata.patch
deleted file mode 100644
index b89476bb5fcb..000000000000
--- a/pkgs/applications/editors/cudatext/proc_globdata.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-diff --git i/app/proc_globdata.pas w/app/proc_globdata.pas
-index d161b09c7..0fcfbdc09 100644
---- i/app/proc_globdata.pas
-+++ w/app/proc_globdata.pas
-@@ -1342,6 +1342,7 @@ begin
- 
-   {$ifdef unix}
-   for Dir in [
-+              '@python3@/lib',
-               '/usr/lib64',
-               '/usr/lib',
-               '/usr/lib/x86_64-linux-gnu'
-@@ -1364,7 +1365,7 @@ var
- function GetDirPrecopy: string;
- begin
-   {$ifdef linux}
--  exit('/usr/share/cudatext');
-+  exit('@out@/share/cudatext');
-   {$endif}
- 
-   {$ifdef darwin}
-@@ -2056,7 +2057,7 @@ begin
-     FindWrapAtEdge_Delay:= 350;
-     FindWrapAtEdge_ThemeItem:= ''; //'EdMarkedRangeBg';
- 
--    AllowProgramUpdates:= true;
-+    AllowProgramUpdates:= false;
-     EscapeClose:= false;
-     EscapeCloseConsole:= true;
-     EscapeCloseFinder:= true;
diff --git a/pkgs/applications/editors/cudatext/update.sh b/pkgs/applications/editors/cudatext/update.sh
deleted file mode 100755
index 3ed1f8d56dc3..000000000000
--- a/pkgs/applications/editors/cudatext/update.sh
+++ /dev/null
@@ -1,33 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnused jq nix-prefetch moreutils
-
-set -euo pipefail
-cd "$(dirname "$0")"
-
-nixpkgs="$(git rev-parse --show-toplevel)"
-
-oldVersion=$(nix-instantiate --eval -E "(import \"$nixpkgs\" { config = {}; overlays = []; }).cudatext.version" | tr -d '"')
-version=$(curl -s https://api.github.com/repos/Alexey-T/CudaText/releases/latest | jq -r '.tag_name')
-
-if [[ $version == $oldVersion ]]; then
-  echo "Already at latest version $version"
-  exit 0
-fi
-echo "New version: $version"
-
-url="https://github.com/Alexey-T/CudaText/archive/refs/tags/${version}.tar.gz"
-hash=$(nix-prefetch-url --quiet --unpack --type sha256 $url)
-sriHash=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 $hash)
-
-sed -i "s#version = \".*\"#version = \"$version\"#" default.nix
-sed -i "s#hash = \".*\"#hash = \"$sriHash\"#" default.nix
-
-while IFS=$'\t' read repo owner rev; do
-  latest=$(curl -s https://api.github.com/repos/${owner}/${repo}/releases/latest | jq -r '.tag_name')
-  if [ "$latest" != "$rev" ]; then
-    url="https://github.com/${owner}/${repo}/archive/refs/tags/${latest}.tar.gz"
-    hash=$(nix-prefetch-url --quiet --unpack --type sha256 $url)
-    sriHash=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 $hash)
-    jq ".\"${repo}\".rev = \"${latest}\" | .\"${repo}\".hash = \"${sriHash}\"" deps.json | sponge deps.json
-  fi
-done <<< $(jq -r 'to_entries[]|[.key,.value.owner,.value.rev]|@tsv' deps.json)
diff --git a/pkgs/by-name/cu/cudatext-gtk/package.nix b/pkgs/by-name/cu/cudatext-gtk/package.nix
new file mode 100644
index 000000000000..d2afa68f07f1
--- /dev/null
+++ b/pkgs/by-name/cu/cudatext-gtk/package.nix
@@ -0,0 +1,3 @@
+{ cudatext }:
+
+cudatext.override { widgetset = "gtk3"; }
diff --git a/pkgs/by-name/cu/cudatext-qt/package.nix b/pkgs/by-name/cu/cudatext-qt/package.nix
new file mode 100644
index 000000000000..dfed1f03a38b
--- /dev/null
+++ b/pkgs/by-name/cu/cudatext-qt/package.nix
@@ -0,0 +1,3 @@
+{ cudatext }:
+
+cudatext.override { widgetset = "qt5"; }
diff --git a/pkgs/by-name/cu/cudatext/deps.json b/pkgs/by-name/cu/cudatext/deps.json
new file mode 100644
index 000000000000..f05c521228cf
--- /dev/null
+++ b/pkgs/by-name/cu/cudatext/deps.json
@@ -0,0 +1,57 @@
+{
+  "EncConv": {
+    "owner": "Alexey-T",
+    "rev": "2024.12.15",
+    "hash": "sha256-d57cOh4ucStPxOBYDt8+w1ITpCMbJW69T8mCfgJky3A="
+  },
+  "ATBinHex-Lazarus": {
+    "owner": "Alexey-T",
+    "rev": "2025.09.10",
+    "hash": "sha256-opt0gy2e+cptPWhPaSjWBikVRiAVTxwtIatdvzpc7eY="
+  },
+  "ATFlatControls": {
+    "owner": "Alexey-T",
+    "rev": "2026.05.06",
+    "hash": "sha256-qqFYaY9Bm6yMSlMlO/Uwot2Ix0TsxEb21d7X/zCvTyQ="
+  },
+  "ATSynEdit": {
+    "owner": "Alexey-T",
+    "rev": "2026.05.20",
+    "hash": "sha256-r3DARtsBEXxkC9wBGuIuY6qU9GQcXPeakQsK2P8zXI0="
+  },
+  "ATSynEdit_Cmp": {
+    "owner": "Alexey-T",
+    "rev": "2025.02.15",
+    "hash": "sha256-mCb2112u5cQOsGpJdgJKZnDsAQs5p5+rSINTs4BaQeQ="
+  },
+  "EControl": {
+    "owner": "Alexey-T",
+    "rev": "2026.05.06",
+    "hash": "sha256-G2OSGA5MVaZC/6H0agio6cbUg1iXYEz7YszBoRwcPwI="
+  },
+  "ATSynEdit_Ex": {
+    "owner": "Alexey-T",
+    "rev": "2026.01.19",
+    "hash": "sha256-gfx+2HbssaB1frc8QQh3ua+Z4lEM2JnQtSPNZVusaTM="
+  },
+  "Python-for-Lazarus": {
+    "owner": "Alexey-T",
+    "rev": "2024.10.15",
+    "hash": "sha256-HKo4GRZ91VDRc6AKs+lJYsFvgd+5VQlFY6pkg3gXz/s="
+  },
+  "Emmet-Pascal": {
+    "owner": "Alexey-T",
+    "rev": "2023.12.02",
+    "hash": "sha256-NDYhjmVGiw9UKfOQhXLdJiTaGZeTs8kr2hBujI2s+3E="
+  },
+  "CudaText-lexers": {
+    "owner": "CudaText-addons",
+    "rev": "2026.04.05",
+    "hash": "sha256-LtyfXEaIDjbivuL05E00U8Myy1mQFCzl9LQjiEr4U/E="
+  },
+  "bgrabitmap": {
+    "owner": "bgrabitmap",
+    "rev": "v11.6.6",
+    "hash": "sha256-bA8tvo7Srm5kIZTVWEA2+gjqHab7LByyL/zqdQxeFlA="
+  }
+}
diff --git a/pkgs/by-name/cu/cudatext/package.nix b/pkgs/by-name/cu/cudatext/package.nix
new file mode 100644
index 000000000000..21dad5046557
--- /dev/null
+++ b/pkgs/by-name/cu/cudatext/package.nix
@@ -0,0 +1,146 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  coreutils,
+  lazarus,
+  fpc,
+  libx11,
+
+  # GTK3
+  harfbuzz,
+  pango,
+  cairo,
+  glib,
+  atk,
+  gtk3,
+  gdk-pixbuf,
+  python3,
+  wrapGAppsHook3,
+
+  # Qt5
+  libsForQt5,
+
+  widgetset ? "qt5",
+  # See https://github.com/Alexey-T/CudaText-lexers
+  additionalLexers ? [ "Nix" ],
+}:
+
+assert builtins.elem widgetset [
+  "gtk3"
+  "qt5"
+];
+
+let
+  deps = lib.mapAttrs (
+    name: spec:
+    fetchFromGitHub {
+      repo = name;
+      inherit (spec) owner rev hash;
+    }
+  ) (lib.importJSON ./deps.json);
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cudatext";
+  version = "1.234.4.0";
+
+  src = fetchFromGitHub {
+    owner = "Alexey-T";
+    repo = "CudaText";
+    tag = finalAttrs.version;
+    hash = "sha256-eVdV02R1YZ3mdoucEoyp7iKhA30+QJNAqdbnOz2Xjy4=";
+  };
+
+  patches = [ ./proc_globdata.patch ];
+
+  postPatch = ''
+    substituteInPlace app/proc_globdata.pas \
+      --subst-var out \
+      --subst-var-by python3 ${python3}
+    substituteInPlace app/proc_editor_saving.pas \
+      --replace-fail '/bin/cp' "${coreutils}/bin/cp"
+  '';
+
+  nativeBuildInputs = [
+    lazarus
+    fpc
+  ]
+  ++ lib.optional (widgetset == "gtk3") wrapGAppsHook3 # required for FileChooser
+  ++ lib.optional (widgetset == "qt5") libsForQt5.wrapQtAppsHook;
+
+  buildInputs = [
+    libx11
+  ]
+  ++ lib.optionals (widgetset == "gtk3") [
+    harfbuzz
+    pango
+    cairo
+    glib
+    atk
+    gdk-pixbuf
+    gtk3
+  ]
+  ++ lib.optional (widgetset == "qt5") libsForQt5.libqtpas;
+
+  env.NIX_LDFLAGS = toString [
+    "--as-needed"
+    "-rpath"
+    (lib.makeLibraryPath finalAttrs.buildInputs)
+  ];
+
+  buildPhase =
+    lib.concatStringsSep "\n" (
+      lib.mapAttrsToList (name: dep: ''
+        cp -r ${dep} ${name}
+      '') deps
+    )
+    + ''
+      lazbuild --lazarusdir=${lazarus}/share/lazarus --pcp=./lazarus --ws=${widgetset} \
+        bgrabitmap/bgrabitmap/bgrabitmappack.lpk \
+        EncConv/encconv/encconv_package.lpk \
+        ATBinHex-Lazarus/atbinhex/atbinhex_package.lpk \
+        ATFlatControls/atflatcontrols/atflatcontrols_package.lpk \
+        ATSynEdit/atsynedit/atsynedit_package.lpk \
+        ATSynEdit_Cmp/atsynedit_cmp/atsynedit_cmp_package.lpk \
+        EControl/econtrol/econtrol_package.lpk \
+        ATSynEdit_Ex/atsynedit_ex/atsynedit_ex_package.lpk \
+        Python-for-Lazarus/python4lazarus/python4lazarus_package.lpk \
+        Emmet-Pascal/emmet/emmet_package.lpk \
+        app/cudatext.lpi
+    '';
+
+  installPhase = ''
+    install -Dm755 app/cudatext -t $out/bin
+
+    install -dm755 $out/share/cudatext
+    cp -r app/{data,py,settings_default} $out/share/cudatext
+
+    install -Dm644 setup/debfiles/cudatext-512.png -t $out/share/pixmaps
+    install -Dm644 setup/debfiles/cudatext.desktop -t $out/share/applications
+  ''
+  + lib.concatMapStringsSep "\n" (lexer: ''
+    if [ -d "CudaText-lexers/${lexer}" ]; then
+      install -Dm644 CudaText-lexers/${lexer}/*.{cuda-lexmap,lcf} $out/share/cudatext/data/lexlib
+    else
+      echo "${lexer} lexer not found"
+      exit 1
+    fi
+  '') additionalLexers;
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Cross-platform code editor";
+    longDescription = ''
+      Text/code editor with lite UI. Syntax highlighting for 200+ languages.
+      Config system in JSON files. Multi-carets and multi-selections.
+      Search and replace with RegEx. Extendable by Python plugins and themes.
+    '';
+    homepage = "https://cudatext.github.io/";
+    changelog = "https://cudatext.github.io/history.txt";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ sikmir ];
+    platforms = lib.platforms.linux;
+    mainProgram = "cudatext";
+  };
+})
diff --git a/pkgs/by-name/cu/cudatext/proc_globdata.patch b/pkgs/by-name/cu/cudatext/proc_globdata.patch
new file mode 100644
index 000000000000..b89476bb5fcb
--- /dev/null
+++ b/pkgs/by-name/cu/cudatext/proc_globdata.patch
@@ -0,0 +1,30 @@
+diff --git i/app/proc_globdata.pas w/app/proc_globdata.pas
+index d161b09c7..0fcfbdc09 100644
+--- i/app/proc_globdata.pas
++++ w/app/proc_globdata.pas
+@@ -1342,6 +1342,7 @@ begin
+ 
+   {$ifdef unix}
+   for Dir in [
++              '@python3@/lib',
+               '/usr/lib64',
+               '/usr/lib',
+               '/usr/lib/x86_64-linux-gnu'
+@@ -1364,7 +1365,7 @@ var
+ function GetDirPrecopy: string;
+ begin
+   {$ifdef linux}
+-  exit('/usr/share/cudatext');
++  exit('@out@/share/cudatext');
+   {$endif}
+ 
+   {$ifdef darwin}
+@@ -2056,7 +2057,7 @@ begin
+     FindWrapAtEdge_Delay:= 350;
+     FindWrapAtEdge_ThemeItem:= ''; //'EdMarkedRangeBg';
+ 
+-    AllowProgramUpdates:= true;
++    AllowProgramUpdates:= false;
+     EscapeClose:= false;
+     EscapeCloseConsole:= true;
+     EscapeCloseFinder:= true;
diff --git a/pkgs/by-name/cu/cudatext/update.sh b/pkgs/by-name/cu/cudatext/update.sh
new file mode 100755
index 000000000000..eb5eb43c46fa
--- /dev/null
+++ b/pkgs/by-name/cu/cudatext/update.sh
@@ -0,0 +1,33 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnused jq nix-prefetch moreutils
+
+set -euo pipefail
+cd "$(dirname "$0")"
+
+nixpkgs="$(git rev-parse --show-toplevel)"
+
+oldVersion=$(nix-instantiate --eval -E "(import \"$nixpkgs\" { config = {}; overlays = []; }).cudatext.version" | tr -d '"')
+version=$(curl -s https://api.github.com/repos/Alexey-T/CudaText/releases/latest | jq -r '.tag_name')
+
+if [[ $version == $oldVersion ]]; then
+  echo "Already at latest version $version"
+  exit 0
+fi
+echo "New version: $version"
+
+url="https://github.com/Alexey-T/CudaText/archive/refs/tags/${version}.tar.gz"
+hash=$(nix-prefetch-url --quiet --unpack --type sha256 $url)
+sriHash=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 $hash)
+
+sed -i "s#version = \".*\"#version = \"$version\"#" package.nix
+sed -i "s#hash = \".*\"#hash = \"$sriHash\"#" package.nix
+
+while IFS=$'\t' read repo owner rev; do
+  latest=$(curl -s https://api.github.com/repos/${owner}/${repo}/releases/latest | jq -r '.tag_name')
+  if [ "$latest" != "$rev" ]; then
+    url="https://github.com/${owner}/${repo}/archive/refs/tags/${latest}.tar.gz"
+    hash=$(nix-prefetch-url --quiet --unpack --type sha256 $url)
+    sriHash=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 $hash)
+    jq ".\"${repo}\".rev = \"${latest}\" | .\"${repo}\".hash = \"${sriHash}\"" deps.json | sponge deps.json
+  fi
+done <<< $(jq -r 'to_entries[]|[.key,.value.owner,.value.rev]|@tsv' deps.json)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 83b4f8b614e0..fe7f280b5268 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8796,10 +8796,6 @@ with pkgs;
 
   codeblocksFull = codeblocks.override { contribPlugins = true; };
 
-  cudatext-qt = callPackage ../applications/editors/cudatext { widgetset = "qt5"; };
-  cudatext-gtk = callPackage ../applications/editors/cudatext { widgetset = "gtk3"; };
-  cudatext = cudatext-qt;
-
   darcs = haskell.lib.compose.disableCabalFlag "library" (
     haskell.lib.compose.justStaticExecutables haskellPackages.darcs
   );
