From: "maouai233" <maouai233@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] realvnc-vnc-viewer: wrap in buildFHSEnv for xdg-mime
Date: Wed, 26 Aug 2026 15:44:54 +0000
Message-ID: <556768.patch.2e32e8d30f14@nixpkgs.nixlore.dev>
In-Reply-To: <556768@nixpkgs.nixlore.dev>
References: <556768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556768/commits/2e32e8d30f146e66e6c3d4d07fce01201e618974
X-GitHub-Login: ljQAQ233
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/realvnc-vnc-viewer/linux.nix | 109 ++++++++++++-------
 1 file changed, 70 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/re/realvnc-vnc-viewer/linux.nix b/pkgs/by-name/re/realvnc-vnc-viewer/linux.nix
index 95053e3e47dc..81359db1e7d6 100644
--- a/pkgs/by-name/re/realvnc-vnc-viewer/linux.nix
+++ b/pkgs/by-name/re/realvnc-vnc-viewer/linux.nix
@@ -3,56 +3,87 @@
   fetchurl,
   autoPatchelfHook,
   rpmextract,
+  buildFHSEnv,
   libx11,
   libxext,
+  libepoxy,
+  fontconfig,
+  glib,
+  gtk3,
+  xdg-utils,
+  shared-mime-info,
+  desktop-file-utils,
   pname,
   version,
   meta,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
-  inherit pname version;
-
-  src =
-    {
-      "x86_64-linux" = fetchurl rec {
-        name = "VNC-Viewer-${finalAttrs.version}-Linux-x64.rpm";
-        url = "https://downloads.realvnc.com/download/file/viewer.files/${name}";
-        hash = "sha256-rIOP7d8qrOeMgaQRYo+GRXT1fLnPegdpONT0p5aBCxM=";
-      };
-    }
-    .${stdenv.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    rpmextract
-  ];
-  buildInputs = [
-    libx11
-    libxext
-    stdenv.cc.cc.libgcc or null
-  ];
+let
+  vncviewer-unwrapped = stdenv.mkDerivation (finalAttrs: {
+    inherit pname version;
 
-  unpackPhase = ''
-    rpmextract $src
-  '';
+    src =
+      {
+        "x86_64-linux" = fetchurl rec {
+          name = "RealVNC-Connect-Viewer-${finalAttrs.version}-Linux-x64.rpm";
+          url = "https://downloads.realvnc.com/download/file/realvnc-connect-viewer/${name}";
+          hash = "sha256-x/NG9ivYUbtrFxksglCLF+lGA2OO2VdEN1qPsvum7tQ=";
+        };
+      }
+      .${stdenv.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
-  postPatch = ''
-    substituteInPlace ./usr/share/applications/realvnc-vncviewer.desktop \
-      --replace /usr/share/icons/hicolor/48x48/apps/vncviewer48x48.png vncviewer48x48.png
-    substituteInPlace ./usr/share/mimelnk/application/realvnc-vncviewer-mime.desktop \
-      --replace /usr/share/icons/hicolor/48x48/apps/vncviewer48x48.png vncviewer48x48.png
-  '';
+    nativeBuildInputs = [
+      autoPatchelfHook
+      rpmextract
+    ];
+    buildInputs = [
+      libx11
+      libxext
+      libepoxy
+      fontconfig
+      glib
+      gtk3
+      stdenv.cc.cc.libgcc or null
+    ];
+
+    unpackPhase = ''
+      rpmextract $src
+    '';
 
-  installPhase = ''
-    runHook preInstall
+    installPhase = ''
+      runHook preInstall
 
-    mv usr $out
+      mv usr $out
+      find $out -xtype l -delete
 
-    runHook postInstall
+      runHook postInstall
+    '';
+  });
+in
+buildFHSEnv {
+  # buildFHSEnv needed because the newer version uses a tricky hardcoded external binary path:
+  # /usr/bin/xdg-mime. Otherwise a crash will take place when openning browser or signing in
+  inherit pname version meta;
+
+  runScript = "${vncviewer-unwrapped}/lib/rvncconnect/rvncconnect";
+
+  extraInstallCommands = ''
+    mkdir -p $out/share/applications
+    mkdir -p $out/share/icons
+    cp -r ${vncviewer-unwrapped}/share/applications/. $out/share/applications/
+    cp -r ${vncviewer-unwrapped}/share/icons/. $out/share/icons/
+
+    substituteInPlace $out/share/applications/com.realvnc.rvncconnect.desktop \
+      --replace-fail /usr/lib/rvncconnect/rvncconnect $out/bin/realvnc-vnc-viewer \
+      --replace-fail /usr/share/icons/hicolor/scalable/apps/com.realvnc.rvncconnect.svg $out/share/icons/hicolor/scalable/apps/com.realvnc.rvncconnect.svg
+    substituteInPlace $out/share/applications/com.realvnc.rvncconnect.connect.uri.desktop \
+      --replace-fail /usr/lib/rvncconnect/rvncconnect $out/bin/realvnc-vnc-viewer
   '';
 
-  meta = meta // {
-    mainProgram = "vncviewer";
-  };
-})
+  targetPkgs = pkgs: [
+    vncviewer-unwrapped
+    xdg-utils
+    shared-mime-info
+    desktop-file-utils
+  ];
+}
