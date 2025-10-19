From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cutecom: move to by-name
Date: Sun, 19 Oct 2025 11:33:07 +0000
Message-ID: <453508.patch.a3dbd9ed85e3@nixpkgs.nixlore.dev>
In-Reply-To: <453508@nixpkgs.nixlore.dev>
References: <453508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453508/commits/a3dbd9ed85e397212d49819e6722769e622e4304
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cutecom/package.nix | 53 ++++++++++++++++++++++++++++
 pkgs/tools/misc/cutecom/default.nix | 54 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 --
 3 files changed, 53 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/cu/cutecom/package.nix
 delete mode 100644 pkgs/tools/misc/cutecom/default.nix

diff --git a/pkgs/by-name/cu/cutecom/package.nix b/pkgs/by-name/cu/cutecom/package.nix
new file mode 100644
index 000000000000..ce246c196ce0
--- /dev/null
+++ b/pkgs/by-name/cu/cutecom/package.nix
@@ -0,0 +1,53 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  qt5,
+  cmake,
+}:
+
+stdenv.mkDerivation {
+  pname = "cutecom";
+  version = "0.51.0+patch";
+
+  src = fetchFromGitLab {
+    owner = "cutecom";
+    repo = "cutecom";
+    rev = "70d0c497acf8f298374052b2956bcf142ed5f6ca";
+    sha256 = "X8jeESt+x5PxK3rTNC1h1Tpvue2WH09QRnG2g1eMoEE=";
+  };
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace "/Applications" "$out/Applications"
+  '';
+
+  buildInputs = [ qt5.qtserialport ];
+  nativeBuildInputs = [
+    cmake
+    qt5.wrapQtAppsHook
+  ];
+
+  postInstall =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        mkdir -p $out/Applications
+      ''
+    else
+      ''
+        cd ..
+        mkdir -p "$out"/share/{applications,icons/hicolor/scalable/apps,man/man1}
+        cp cutecom.desktop "$out/share/applications"
+        cp images/cutecom.svg "$out/share/icons/hicolor/scalable/apps"
+        cp cutecom.1 "$out/share/man/man1"
+      '';
+
+  meta = with lib; {
+    description = "Graphical serial terminal";
+    homepage = "https://gitlab.com/cutecom/cutecom/";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ bennofs ];
+    platforms = platforms.unix;
+    mainProgram = "cutecom";
+  };
+}
diff --git a/pkgs/tools/misc/cutecom/default.nix b/pkgs/tools/misc/cutecom/default.nix
deleted file mode 100644
index 2ef00647be52..000000000000
--- a/pkgs/tools/misc/cutecom/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  qtserialport,
-  cmake,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation {
-  pname = "cutecom";
-  version = "0.51.0+patch";
-
-  src = fetchFromGitLab {
-    owner = "cutecom";
-    repo = "cutecom";
-    rev = "70d0c497acf8f298374052b2956bcf142ed5f6ca";
-    sha256 = "X8jeESt+x5PxK3rTNC1h1Tpvue2WH09QRnG2g1eMoEE=";
-  };
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace "/Applications" "$out/Applications"
-  '';
-
-  buildInputs = [ qtserialport ];
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-  ];
-
-  postInstall =
-    if stdenv.hostPlatform.isDarwin then
-      ''
-        mkdir -p $out/Applications
-      ''
-    else
-      ''
-        cd ..
-        mkdir -p "$out"/share/{applications,icons/hicolor/scalable/apps,man/man1}
-        cp cutecom.desktop "$out/share/applications"
-        cp images/cutecom.svg "$out/share/icons/hicolor/scalable/apps"
-        cp cutecom.1 "$out/share/man/man1"
-      '';
-
-  meta = with lib; {
-    description = "Graphical serial terminal";
-    homepage = "https://gitlab.com/cutecom/cutecom/";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ bennofs ];
-    platforms = platforms.unix;
-    mainProgram = "cutecom";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 486b519307ce..50de8068e28a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10920,8 +10920,6 @@ with pkgs;
     hamlib = hamlib_4;
   };
 
-  cutecom = libsForQt5.callPackage ../tools/misc/cutecom { };
-
   darcs = haskell.lib.compose.disableCabalFlag "library" (
     haskell.lib.compose.justStaticExecutables haskellPackages.darcs
   );
