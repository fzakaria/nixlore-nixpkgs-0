From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] deconz: move to pkgs/by-name
Date: Thu, 22 Jan 2026 07:33:53 +0000
Message-ID: <482587.patch.61b1f141c6d4@nixpkgs.nixlore.dev>
In-Reply-To: <482587@nixpkgs.nixlore.dev>
References: <482587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482587/commits/61b1f141c6d481741abfd50f2dc6f90bc17819b1
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/de/deconz/package.nix | 96 +++++++++++++++++++++++++++++
 pkgs/servers/deconz/default.nix    | 98 ------------------------------
 pkgs/top-level/all-packages.nix    |  2 -
 3 files changed, 96 insertions(+), 100 deletions(-)
 create mode 100644 pkgs/by-name/de/deconz/package.nix
 delete mode 100644 pkgs/servers/deconz/default.nix

diff --git a/pkgs/by-name/de/deconz/package.nix b/pkgs/by-name/de/deconz/package.nix
new file mode 100644
index 000000000000..e50f106b63a2
--- /dev/null
+++ b/pkgs/by-name/de/deconz/package.nix
@@ -0,0 +1,96 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  qt5,
+  dpkg,
+  autoPatchelfHook,
+  openssl,
+  libredirect,
+  makeWrapper,
+  gzip,
+  gnutar,
+  nixosTests,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "deconz";
+  version = "2.31.2";
+
+  src = fetchurl {
+    url = "https://deconz.dresden-elektronik.de/ubuntu/beta/deconz-${version}-qt5.deb";
+    sha256 = "sha256-FiZFi7nRVn4i4KEAFc0P+5MPNw/DzBTds06jXvC7qGg=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    makeWrapper
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt5.qtserialport
+    qt5.qtwebsockets
+    openssl
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    dpkg -x $src ./deconz-src
+
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out"
+    cp -r deconz-src/* "$out"
+
+    # Flatten /usr and manually merge lib/ and usr/lib/, since mv refuses to.
+    mv "$out/lib" "$out/orig_lib"
+    mv "$out/usr/"* "$out/"
+    mkdir -p "$out/lib/systemd/system/"
+    mv "$out/orig_lib/systemd/system/"* "$out/lib/systemd/system/"
+    rmdir "$out/orig_lib/systemd/system"
+    rmdir "$out/orig_lib/systemd"
+    rmdir "$out/orig_lib"
+    rmdir "$out/usr"
+
+    for f in "$out/lib/systemd/system/"*.service \
+             "$out/share/applications/"*.desktop; do
+        substituteInPlace "$f" \
+            --replace "/usr/" "$out/"
+    done
+
+    for p in "$out/bin/deCONZ" "$out/bin/GCFFlasher_internal.bin"; do
+        wrapProgram "$p" \
+            --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
+            --set NIX_REDIRECTS "/usr/share=$out/share:/usr/bin=$out/bin" \
+            --prefix PATH : "${
+              lib.makeBinPath [
+                gzip
+                gnutar
+              ]
+            }"
+    done
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    tests = { inherit (nixosTests) deconz; };
+  };
+
+  meta = {
+    description = "Manage Zigbee network with ConBee, ConBee II or RaspBee hardware";
+    homepage = "https://www.dresden-elektronik.com/wireless/software/deconz.html";
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ bjornfor ];
+    mainProgram = "deCONZ";
+  };
+}
diff --git a/pkgs/servers/deconz/default.nix b/pkgs/servers/deconz/default.nix
deleted file mode 100644
index d7ea9aeb32e7..000000000000
--- a/pkgs/servers/deconz/default.nix
+++ /dev/null
@@ -1,98 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  wrapQtAppsHook,
-  dpkg,
-  autoPatchelfHook,
-  qtserialport,
-  qtwebsockets,
-  openssl,
-  libredirect,
-  makeWrapper,
-  gzip,
-  gnutar,
-  nixosTests,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "deconz";
-  version = "2.31.2";
-
-  src = fetchurl {
-    url = "https://deconz.dresden-elektronik.de/ubuntu/beta/deconz-${version}-qt5.deb";
-    sha256 = "sha256-FiZFi7nRVn4i4KEAFc0P+5MPNw/DzBTds06jXvC7qGg=";
-  };
-
-  nativeBuildInputs = [
-    dpkg
-    autoPatchelfHook
-    makeWrapper
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtserialport
-    qtwebsockets
-    openssl
-  ];
-
-  unpackPhase = ''
-    runHook preUnpack
-
-    dpkg -x $src ./deconz-src
-
-    runHook postUnpack
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p "$out"
-    cp -r deconz-src/* "$out"
-
-    # Flatten /usr and manually merge lib/ and usr/lib/, since mv refuses to.
-    mv "$out/lib" "$out/orig_lib"
-    mv "$out/usr/"* "$out/"
-    mkdir -p "$out/lib/systemd/system/"
-    mv "$out/orig_lib/systemd/system/"* "$out/lib/systemd/system/"
-    rmdir "$out/orig_lib/systemd/system"
-    rmdir "$out/orig_lib/systemd"
-    rmdir "$out/orig_lib"
-    rmdir "$out/usr"
-
-    for f in "$out/lib/systemd/system/"*.service \
-             "$out/share/applications/"*.desktop; do
-        substituteInPlace "$f" \
-            --replace "/usr/" "$out/"
-    done
-
-    for p in "$out/bin/deCONZ" "$out/bin/GCFFlasher_internal.bin"; do
-        wrapProgram "$p" \
-            --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
-            --set NIX_REDIRECTS "/usr/share=$out/share:/usr/bin=$out/bin" \
-            --prefix PATH : "${
-              lib.makeBinPath [
-                gzip
-                gnutar
-              ]
-            }"
-    done
-
-    runHook postInstall
-  '';
-
-  passthru = {
-    tests = { inherit (nixosTests) deconz; };
-  };
-
-  meta = {
-    description = "Manage Zigbee network with ConBee, ConBee II or RaspBee hardware";
-    homepage = "https://www.dresden-elektronik.com/wireless/software/deconz.html";
-    license = lib.licenses.unfree;
-    platforms = [ "x86_64-linux" ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = with lib.maintainers; [ bjornfor ];
-    mainProgram = "deCONZ";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index acf58b40a899..9a9c2d369631 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8575,8 +8575,6 @@ with pkgs;
 
   dcnnt = python3Packages.callPackage ../servers/dcnnt { };
 
-  deconz = qt5.callPackage ../servers/deconz { };
-
   dict = callPackage ../servers/dict {
     flex = flex_2_5_35;
     libmaa = callPackage ../servers/dict/libmaa.nix { };
