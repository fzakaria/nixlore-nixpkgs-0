From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] ubpm: migrate to pkgs/by-name
Date: Tue, 11 Nov 2025 03:25:45 +0000
Message-ID: <460553.patch.8bef8179aff9@nixpkgs.nixlore.dev>
In-Reply-To: <460553@nixpkgs.nixlore.dev>
References: <460553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460553/commits/8bef8179aff9267bd206fe17a287e1bb5b03d1ca
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ubpm/default.nix | 67 -------------------------
 pkgs/by-name/ub/ubpm/package.nix        | 61 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 -
 3 files changed, 61 insertions(+), 69 deletions(-)
 delete mode 100644 pkgs/applications/misc/ubpm/default.nix
 create mode 100644 pkgs/by-name/ub/ubpm/package.nix

diff --git a/pkgs/applications/misc/ubpm/default.nix b/pkgs/applications/misc/ubpm/default.nix
deleted file mode 100644
index 2cb89b59c296..000000000000
--- a/pkgs/applications/misc/ubpm/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitea,
-  qmake,
-  qttools,
-  qtbase,
-  qtserialport,
-  qtconnectivity,
-  qtcharts,
-  wrapQtAppsHook,
-  fetchpatch,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ubpm";
-  version = "1.10.0";
-
-  src = fetchFromGitea {
-    domain = "codeberg.org";
-    owner = "LazyT";
-    repo = "ubpm";
-    rev = finalAttrs.version;
-    hash = "sha256-BUUn1WyLT7nm4I+2SpO1ZtIf8isGDy8Za15SiO7sXL8=";
-  };
-
-  patches = [
-    # fixes qmake for nix
-    (fetchpatch {
-      url = "https://codeberg.org/LazyT/ubpm/commit/f18841d6473cab9aa2a9d4c02392b8e103245ef6.diff";
-      hash = "sha256-lgXWu8PUUCt66btj6hVgOFXz3U1BJM3ataSo1MpHkfU=";
-    })
-  ];
-
-  preConfigure = ''
-    cd ./sources/
-  '';
-
-  postFixup = ''
-    wrapQtApp $out/bin/ubpm
-  '';
-
-  nativeBuildInputs = [
-    qmake
-    qttools
-    wrapQtAppsHook
-  ];
-
-  # *.so plugins are being wrapped automatically which breaks them
-  dontWrapQtApps = true;
-
-  buildInputs = [
-    qtbase
-    qtserialport
-    qtconnectivity
-    qtcharts
-  ];
-
-  meta = {
-    homepage = "https://codeberg.org/LazyT/ubpm";
-    description = "Universal Blood Pressure Manager";
-    mainProgram = "ubpm";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ kurnevsky ];
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-})
diff --git a/pkgs/by-name/ub/ubpm/package.nix b/pkgs/by-name/ub/ubpm/package.nix
new file mode 100644
index 000000000000..04ef9da72b77
--- /dev/null
+++ b/pkgs/by-name/ub/ubpm/package.nix
@@ -0,0 +1,61 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitea,
+  libsForQt5,
+  fetchpatch,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ubpm";
+  version = "1.10.0";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "LazyT";
+    repo = "ubpm";
+    rev = finalAttrs.version;
+    hash = "sha256-BUUn1WyLT7nm4I+2SpO1ZtIf8isGDy8Za15SiO7sXL8=";
+  };
+
+  patches = [
+    # fixes qmake for nix
+    (fetchpatch {
+      url = "https://codeberg.org/LazyT/ubpm/commit/f18841d6473cab9aa2a9d4c02392b8e103245ef6.diff";
+      hash = "sha256-lgXWu8PUUCt66btj6hVgOFXz3U1BJM3ataSo1MpHkfU=";
+    })
+  ];
+
+  preConfigure = ''
+    cd ./sources/
+  '';
+
+  postFixup = ''
+    wrapQtApp $out/bin/ubpm
+  '';
+
+  nativeBuildInputs = [
+    libsForQt5.qmake
+    libsForQt5.qttools
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  # *.so plugins are being wrapped automatically which breaks them
+  dontWrapQtApps = true;
+
+  buildInputs = [
+    libsForQt5.qtbase
+    libsForQt5.qtserialport
+    libsForQt5.qtconnectivity
+    libsForQt5.qtcharts
+  ];
+
+  meta = {
+    homepage = "https://codeberg.org/LazyT/ubpm";
+    description = "Universal Blood Pressure Manager";
+    mainProgram = "ubpm";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ kurnevsky ];
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3a4b3203986a..fe99587ed716 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4008,8 +4008,6 @@ with pkgs;
     python3Packages.callPackage ../applications/misc/twitch-chat-downloader
       { };
 
-  ubpm = libsForQt5.callPackage ../applications/misc/ubpm { };
-
   uftraceFull = uftrace.override {
     withLuaJIT = true;
     withPython = true;
