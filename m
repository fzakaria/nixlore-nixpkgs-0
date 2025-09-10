From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] thedesk: 24.2.1 -> 25.1.1
Date: Wed, 10 Sep 2025 11:37:18 +0000
Message-ID: <441743.patch.ce221daf4546@nixpkgs.nixlore.dev>
In-Reply-To: <441743@nixpkgs.nixlore.dev>
References: <441743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441743/commits/ce221daf4546e54b6807e8f2c7518ccc8306dfc5
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thedesk/package.nix | 50 +++++++++++++++--------------
 1 file changed, 26 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/th/thedesk/package.nix b/pkgs/by-name/th/thedesk/package.nix
index 7d91dd87ca17..70bad5b83682 100644
--- a/pkgs/by-name/th/thedesk/package.nix
+++ b/pkgs/by-name/th/thedesk/package.nix
@@ -5,65 +5,67 @@
   dpkg,
   autoPatchelfHook,
   makeWrapper,
-  electron,
   alsa-lib,
   gtk3,
   libxshmfence,
   libgbm,
+  libGL,
+  musl,
   nss,
+  systemd,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "thedesk";
-  version = "24.2.1";
+  version = "25.1.1";
 
   src = fetchurl {
-    url = "https://github.com/cutls/TheDesk/releases/download/v${version}/${pname}_${version}_amd64.deb";
-    sha256 = "sha256-AdjygNnQ3qQB03cGcQ5EB0cY3XXWLrzfCqw/U8tq1Yo=";
+    url = "https://github.com/cutls/thedesk-next/releases/download/v${finalAttrs.version}/thedesk-next_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-ATuK0YiHE0yQUPa4vSEWJRcJOPbvXH6YJ9YKzUojDzk=";
   };
 
   nativeBuildInputs = [
-    dpkg
     autoPatchelfHook
+    dpkg
     makeWrapper
   ];
 
   buildInputs = [
     alsa-lib
     gtk3
-    libxshmfence
     libgbm
+    libGL
+    libxshmfence
+    musl
     nss
   ];
 
-  dontBuild = true;
-  dontConfigure = true;
+  runtimeDependencies = [ systemd ];
 
   installPhase = ''
     runHook preInstall
 
-    mv usr $out
-    mv opt $out
-
-    # binary is not used and probably vulnerable to CVE(s)
-    rm $out/opt/TheDesk/thedesk
-
-    substituteInPlace $out/share/applications/thedesk.desktop \
-      --replace '/opt/TheDesk' $out/bin
-
-    makeWrapper ${electron}/bin/electron $out/bin/thedesk \
-      --add-flags $out/opt/TheDesk/resources/app.asar
+    substituteInPlace usr/share/applications/thedesk-next.desktop \
+      --replace-fail "/opt/TheDesk/thedesk-next" "thedesk"
+    cp --recursive usr $out
+    mkdir $out/libexec $out/bin
+    cp --recursive opt/TheDesk $out/libexec/thedesk
+    ln --symbolic $out/libexec/thedesk/thedesk-next $out/bin/thedesk
 
     runHook postInstall
   '';
 
-  meta = with lib; {
+  preFixup = ''
+    patchelf --add-needed libGL.so.1 $out/libexec/thedesk/thedesk-next
+  '';
+
+  meta = {
     description = "Mastodon/Misskey Client for PC";
     homepage = "https://thedesk.top";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.gpl3Only;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.gpl3Only;
     maintainers = [ ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "thedesk";
   };
-}
+})
