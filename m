From: "Peter H. Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] puddletag: 2.3.0 -> 2.5.0
Date: Sun, 27 Jul 2025 17:03:15 +0000
Message-ID: <428885.patch.fb9cc83d63f3@nixpkgs.nixlore.dev>
In-Reply-To: <428885@nixpkgs.nixlore.dev>
References: <428885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428885/commits/fb9cc83d63f37da0be2814d38323f34428bbeb7e
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/puddletag/default.nix | 87 -------------------
 pkgs/by-name/pu/puddletag/package.nix         | 80 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 80 insertions(+), 89 deletions(-)
 delete mode 100644 pkgs/applications/audio/puddletag/default.nix
 create mode 100644 pkgs/by-name/pu/puddletag/package.nix

diff --git a/pkgs/applications/audio/puddletag/default.nix b/pkgs/applications/audio/puddletag/default.nix
deleted file mode 100644
index 4daeee6d4cb3..000000000000
--- a/pkgs/applications/audio/puddletag/default.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  fetchurl,
-  python3,
-  qtbase,
-  qtwayland,
-  wrapQtAppsHook,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "puddletag";
-  version = "2.3.0";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "puddletag";
-    repo = "puddletag";
-    tag = version;
-    hash = "sha256-oScT8YcQoDf2qZ+J7xKm22Sbfym3tkVUrWT5D2LU5e8=";
-  };
-
-  patches = [
-    (fetchurl {
-      url = "https://github.com/puddletag/puddletag/commit/54074824adb05da42c03d7adfbba94d8e24982f0.patch";
-      hash = "sha256-DkgaFWgp2m2bRuhdXhHW+nxV/2GaCgeRNdwLMYAkcYQ=";
-      name = "fix_for_pyparsing_3_1_2.patch";
-    })
-  ];
-
-  pythonRelaxDeps = true;
-
-  pythonRemoveDeps = [
-    "chromaprint"
-    "pyqt5-qt5"
-  ];
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace share/pixmaps share/icons
-  '';
-
-  buildInputs = [
-    qtbase
-    qtwayland
-  ];
-
-  nativeBuildInputs = [
-    wrapQtAppsHook
-  ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    configobj
-    levenshtein
-    lxml
-    mutagen
-    pyacoustid
-    pyparsing
-    pyqt5
-    rapidfuzz
-    unidecode
-  ];
-
-  # the file should be executable but it isn't so our wrapper doesn't run
-  preFixup = ''
-    chmod 555 $out/bin/puddletag
-    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
-  '';
-
-  doCheck = false; # there are no tests
-
-  dontWrapQtApps = true; # to avoid double-wrapping
-
-  dontStrip = true; # we are not generating any binaries
-
-  meta = with lib; {
-    description = "Audio tag editor similar to the Windows program, Mp3tag";
-    mainProgram = "puddletag";
-    homepage = "https://docs.puddletag.net";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [
-      peterhoeg
-      dschrempf
-    ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/pu/puddletag/package.nix b/pkgs/by-name/pu/puddletag/package.nix
new file mode 100644
index 000000000000..5c3ce77a2cca
--- /dev/null
+++ b/pkgs/by-name/pu/puddletag/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+  libsForQt5,
+}:
+
+let
+  qt = libsForQt5;
+
+in
+python3.pkgs.buildPythonApplication rec {
+  pname = "puddletag";
+  version = "2.5.0";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "puddletag";
+    repo = "puddletag";
+    tag = version;
+    hash = "sha256-Per+olIi2yd2cNRO22Fi6cC7/90AqRP1NpRK1XU1i0A=";
+  };
+
+  pythonRelaxDeps = true;
+
+  pythonRemoveDeps = [
+    "chromaprint"
+    "pyqt5-qt5"
+  ];
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail share/pixmaps share/icons
+  '';
+
+  buildInputs = with qt; [
+    qtbase
+    qtwayland
+  ];
+
+  nativeBuildInputs = with qt; [
+    wrapQtAppsHook
+  ];
+
+  dependencies = with python3.pkgs; [
+    configobj
+    levenshtein
+    lxml
+    mutagen
+    pyacoustid
+    pyparsing
+    pyqt5
+    rapidfuzz
+    unidecode
+  ];
+
+  # the file should be executable but it isn't so our wrapper doesn't run
+  preFixup = ''
+    chmod 555 $out/bin/puddletag
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
+  doCheck = false; # there are no tests
+
+  dontWrapQtApps = true; # to avoid double-wrapping
+
+  dontStrip = true; # we are not generating any binaries
+
+  meta = {
+    description = "Audio tag editor similar to the Windows program, Mp3tag";
+    mainProgram = "puddletag";
+    homepage = "https://docs.puddletag.net";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      peterhoeg
+      dschrempf
+    ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0f3f58c27b75..963c714c51f2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12185,8 +12185,6 @@ with pkgs;
     fftw = fftwSinglePrec;
   };
 
-  puddletag = libsForQt5.callPackage ../applications/audio/puddletag { };
-
   welle-io = qt6Packages.callPackage ../applications/radio/welle-io { };
 
   wireshark = qt6Packages.callPackage ../applications/networking/sniffers/wireshark {
