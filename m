From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] frostwire-bin: migrate to by-name
Date: Thu, 11 Jun 2026 15:03:19 +0000
Message-ID: <530762.patch.51d1c014e982@nixpkgs.nixlore.dev>
In-Reply-To: <530762@nixpkgs.nixlore.dev>
References: <530762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530762/commits/51d1c014e9821a1b0546562cac19f54073aaea77
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 .../p2p/frostwire/frostwire-bin.nix           | 72 -------------------
 pkgs/by-name/fr/frostwire-bin/package.nix     | 72 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 72 insertions(+), 74 deletions(-)
 delete mode 100644 pkgs/applications/networking/p2p/frostwire/frostwire-bin.nix
 create mode 100644 pkgs/by-name/fr/frostwire-bin/package.nix

diff --git a/pkgs/applications/networking/p2p/frostwire/frostwire-bin.nix b/pkgs/applications/networking/p2p/frostwire/frostwire-bin.nix
deleted file mode 100644
index e9a99b4f7c34..000000000000
--- a/pkgs/applications/networking/p2p/frostwire/frostwire-bin.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  jre,
-  makeWrapper,
-  autoPatchelfHook,
-  zlib,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  version = "6.13.3";
-  pname = "frostwire";
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  src = fetchurl {
-    url = "https://github.com/frostwire/frostwire/releases/download/frostwire-desktop-${finalAttrs.version}-build-322/frostwire-${finalAttrs.version}.amd64.tar.gz";
-    hash = "sha256-wRT8Oo+niOFBpEnq3pgjO9jpagZMgSE44V9RBYnGwig=";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    autoPatchelfHook
-  ];
-
-  buildInputs = [
-    stdenv.cc.cc.lib
-    zlib
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin $out/share/frostwire $out/share/applications
-
-    cp -r * $out/share/frostwire/
-
-    rm -rf $out/share/frostwire/jre
-
-    mv $out/share/frostwire/frostwire.desktop $out/share/applications/
-    substituteInPlace $out/share/applications/frostwire.desktop \
-      --replace-fail "Exec=/usr/bin/frostwire %U" "Exec=$out/bin/frostwire %U" \
-      --replace-fail "Icon=frostwire" "Icon=$out/share/frostwire/frostwire.png"
-
-    substituteInPlace $out/share/frostwire/frostwire \
-      --replace-fail "export JAVA_PROGRAM_DIR=/usr/lib/frostwire/jre/bin" "export JAVA_PROGRAM_DIR=${jre}/bin"
-
-    patchShebangs $out/share/frostwire/frostwire
-
-    makeWrapper $out/share/frostwire/frostwire $out/bin/frostwire \
-      --prefix PATH : ${jre}/bin \
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}:$out/share/frostwire" \
-      --set JAVA_HOME "${jre}"
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://www.frostwire.com/";
-    description = "BitTorrent Client and Cloud File Downloader";
-    mainProgram = "frostwire";
-    sourceProvenance = with lib.sourceTypes; [
-      binaryBytecode
-      binaryNativeCode
-    ];
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ gavin ];
-    platforms = [ "x86_64-linux" ];
-  };
-})
diff --git a/pkgs/by-name/fr/frostwire-bin/package.nix b/pkgs/by-name/fr/frostwire-bin/package.nix
new file mode 100644
index 000000000000..e9a99b4f7c34
--- /dev/null
+++ b/pkgs/by-name/fr/frostwire-bin/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  jre,
+  makeWrapper,
+  autoPatchelfHook,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "6.13.3";
+  pname = "frostwire";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://github.com/frostwire/frostwire/releases/download/frostwire-desktop-${finalAttrs.version}-build-322/frostwire-${finalAttrs.version}.amd64.tar.gz";
+    hash = "sha256-wRT8Oo+niOFBpEnq3pgjO9jpagZMgSE44V9RBYnGwig=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+    zlib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/frostwire $out/share/applications
+
+    cp -r * $out/share/frostwire/
+
+    rm -rf $out/share/frostwire/jre
+
+    mv $out/share/frostwire/frostwire.desktop $out/share/applications/
+    substituteInPlace $out/share/applications/frostwire.desktop \
+      --replace-fail "Exec=/usr/bin/frostwire %U" "Exec=$out/bin/frostwire %U" \
+      --replace-fail "Icon=frostwire" "Icon=$out/share/frostwire/frostwire.png"
+
+    substituteInPlace $out/share/frostwire/frostwire \
+      --replace-fail "export JAVA_PROGRAM_DIR=/usr/lib/frostwire/jre/bin" "export JAVA_PROGRAM_DIR=${jre}/bin"
+
+    patchShebangs $out/share/frostwire/frostwire
+
+    makeWrapper $out/share/frostwire/frostwire $out/bin/frostwire \
+      --prefix PATH : ${jre}/bin \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}:$out/share/frostwire" \
+      --set JAVA_HOME "${jre}"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://www.frostwire.com/";
+    description = "BitTorrent Client and Cloud File Downloader";
+    mainProgram = "frostwire";
+    sourceProvenance = with lib.sourceTypes; [
+      binaryBytecode
+      binaryNativeCode
+    ];
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ gavin ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d5998de12685..cdbdcb766a8f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2026,8 +2026,6 @@ with pkgs;
     mkFranzDerivation = callPackage ../applications/networking/instant-messengers/franz/generic.nix { };
   };
 
-  frostwire-bin = callPackage ../applications/networking/p2p/frostwire/frostwire-bin.nix { };
-
   uniscribe = callPackage ../tools/text/uniscribe { };
 
   inherit (callPackages ../tools/filesystems/garage { })
