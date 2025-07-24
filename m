From: "Techtix0" <techtix0@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Fix: license, unnecessary unpackCmd, version and package location
Date: Thu, 24 Jul 2025 23:34:16 +0000
Message-ID: <428181.patch.52983c1b8689@nixpkgs.nixlore.dev>
In-Reply-To: <428181@nixpkgs.nixlore.dev>
References: <428181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428181/commits/52983c1b8689caa5314dba396f3fdb8e0ffca20a
X-GitHub-Login: Techtix0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/z-library/package.nix | 61 ---------------------------
 pkgs/by-name/z-/z-library/package.nix | 59 ++++++++++++++++++++++++++
 2 files changed, 59 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/by-name/so/z-library/package.nix
 create mode 100644 pkgs/by-name/z-/z-library/package.nix

diff --git a/pkgs/by-name/so/z-library/package.nix b/pkgs/by-name/so/z-library/package.nix
deleted file mode 100644
index fa2a385dea43..000000000000
--- a/pkgs/by-name/so/z-library/package.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  libgcc,
-  atkmm,
-  gtk3,
-  fetchurl,
-  qt5,
-  dpkg,
-  cups,
-  autoPatchelfHook,
-  stdenv,
-}:
-stdenv.mkDerivation rec {
-  pname = "z-library";
-  version = "2.4.3";
-
-  src = fetchurl {
-    url = "https://s3proxy.cdn-zlib.sk/te_public_files/soft/linux/zlibrary-setup-latest.deb";
-    hash = "sha256-OywGJdVUAGxK+C14akbLzhkt/5QE6+lchPHteksOLLY=";
-  };
-
-  unpackCmd = "dpkg -x $curSrc source";
-
-  nativeBuildInputs = [
-    dpkg
-    autoPatchelfHook
-    qt5.wrapQtAppsHook
-  ];
-
-  buildInputs = with qt5; [
-    qtbase
-    qtsvg
-    qtwebengine
-    cups
-    libgcc
-    atkmm
-    gtk3
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    cp -r usr/share $out
-    cp -r opt $out
-
-    substituteInPlace $out/share/applications/z-library.desktop --replace-fail 'Exec=/opt/Z-Library/z-library' 'Exec=z-library'
-
-    ln -s $out/opt/Z-Library/z-library $out/bin/z-library
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Z-library desktop app";
-    homepage = "https://1lib.sk/";
-    license = lib.licenses.gpl3Only;
-    maintainers = [ lib.maintainers.Techtix0 ];
-    mainProgram = "$out/bin/z-library";
-  };
-}
diff --git a/pkgs/by-name/z-/z-library/package.nix b/pkgs/by-name/z-/z-library/package.nix
new file mode 100644
index 000000000000..efeca8db97d0
--- /dev/null
+++ b/pkgs/by-name/z-/z-library/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  libgcc,
+  atkmm,
+  gtk3,
+  fetchurl,
+  qt5,
+  dpkg,
+  cups,
+  autoPatchelfHook,
+  stdenv,
+}:
+stdenv.mkDerivation rec {
+  pname = "z-library";
+  version = "2.4.3-unstable-2025-07-26";
+
+  src = fetchurl {
+    url = "https://s3proxy.cdn-zlib.sk/te_public_files/soft/linux/zlibrary-setup-latest.deb";
+    hash = "sha256-OywGJdVUAGxK+C14akbLzhkt/5QE6+lchPHteksOLLY=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = with qt5; [
+    qtbase
+    qtsvg
+    qtwebengine
+    cups
+    libgcc
+    atkmm
+    gtk3
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp -r usr/share $out
+    cp -r opt $out
+
+    substituteInPlace $out/share/applications/z-library.desktop --replace-fail 'Exec=/opt/Z-Library/z-library' 'Exec=z-library'
+
+    ln -s $out/opt/Z-Library/z-library $out/bin/z-library
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Z-library desktop app";
+    homepage = "https://1lib.sk/";
+    license = lib.licenses.unfree;
+    maintainers = [ lib.maintainers.Techtix0 ];
+    mainProgram = "z-library";
+  };
+}
