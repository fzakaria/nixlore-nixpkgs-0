From: "Jaco Malan" <jacomalan.12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eigenwallet: use buildFHSEnv
Date: Sun, 27 Jul 2025 20:41:35 +0000
Message-ID: <428926.patch.2da1204e6a2c@nixpkgs.nixlore.dev>
In-Reply-To: <428926@nixpkgs.nixlore.dev>
References: <428926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428926/commits/2da1204e6a2caf063aa7c20b979f37b5faee82c1
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eigenwallet/package.nix | 84 +++++++++++++++----------
 1 file changed, 52 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/ei/eigenwallet/package.nix b/pkgs/by-name/ei/eigenwallet/package.nix
index fb96c27c1cf1..4fd7cdc4fc9c 100644
--- a/pkgs/by-name/ei/eigenwallet/package.nix
+++ b/pkgs/by-name/ei/eigenwallet/package.nix
@@ -8,45 +8,65 @@
   gdk-pixbuf,
   webkitgtk_4_1,
   gtk3,
+  buildFHSEnv,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
-  name = "eigenwallet";
+let
   version = "2.0.3";
 
-  src = fetchurl {
-    url = "https://github.com/eigenwallet/core/releases/download/${finalAttrs.version}/UnstoppableSwap_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-2uOsZ6IvaQes+FYGQ0cNYlySzjyNwf/3fqk3DJzN+WI=";
-  };
-
-  nativeBuildInputs = [
-    dpkg
-    autoPatchelfHook
-  ];
-
-  buildInputs = [
+  deps = [
     cairo
     gdk-pixbuf
     webkitgtk_4_1
     gtk3
   ];
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out
-    mv {usr/bin,usr/share} $out
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Protocol and desktop application for swapping Monero and Bitcoin";
-    homepage = "https://unstoppableswap.net";
-    maintainers = with lib.maintainers; [ JacoMalan1 ];
-    license = lib.licenses.gpl3Only;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "unstoppableswap-gui-rs";
-  };
-})
+  thisPackage = stdenv.mkDerivation (finalAttrs: {
+    pname = "eigenwallet";
+    inherit version;
+
+    src = fetchurl {
+      url = "https://github.com/eigenwallet/core/releases/download/${finalAttrs.version}/UnstoppableSwap_${finalAttrs.version}_amd64.deb";
+      hash = "sha256-2uOsZ6IvaQes+FYGQ0cNYlySzjyNwf/3fqk3DJzN+WI=";
+    };
+
+    nativeBuildInputs = [
+      dpkg
+      autoPatchelfHook
+    ];
+
+    buildInputs = [
+      cairo
+      gdk-pixbuf
+      webkitgtk_4_1
+      gtk3
+    ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out
+      mv {usr/bin,usr/share} $out
+
+      runHook postInstall
+    '';
+
+    meta = {
+      description = "Protocol and desktop application for swapping Monero and Bitcoin";
+      homepage = "https://unstoppableswap.net";
+      maintainers = with lib.maintainers; [ JacoMalan1 ];
+      license = lib.licenses.gpl3Only;
+      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+      platforms = [ "x86_64-linux" ];
+      mainProgram = "unstoppableswap-gui-rs";
+    };
+  });
+in
+
+buildFHSEnv {
+  name = "unstoppableswap-gui-rs";
+  targetPkgs = _: deps ++ [ thisPackage ];
+  runScript = "unstoppableswap-gui-rs";
+
+  inherit (thisPackage) meta;
+}
