From: "maouai233" <maouai233@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] realvnc-vnc-viewer: switch darwin to pkg format
Date: Wed, 26 Aug 2026 15:44:55 +0000
Message-ID: <556768.patch.706d8d16a4a0@nixpkgs.nixlore.dev>
In-Reply-To: <556768@nixpkgs.nixlore.dev>
References: <556768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556768/commits/706d8d16a4a0c4ba86a7ac70bc0eb46b28f89bb0
X-GitHub-Login: ljQAQ233
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/realvnc-vnc-viewer/darwin.nix | 35 +++++++++++++++----
 1 file changed, 28 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/re/realvnc-vnc-viewer/darwin.nix b/pkgs/by-name/re/realvnc-vnc-viewer/darwin.nix
index 72d5bcb065f9..c6a40c766974 100644
--- a/pkgs/by-name/re/realvnc-vnc-viewer/darwin.nix
+++ b/pkgs/by-name/re/realvnc-vnc-viewer/darwin.nix
@@ -1,7 +1,9 @@
 {
   stdenvNoCC,
   fetchurl,
-  undmg,
+  gzip,
+  xar,
+  cpio,
   pname,
   version,
   meta,
@@ -10,19 +12,38 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   inherit pname version meta;
 
   src = fetchurl rec {
-    name = "VNC-Viewer-${finalAttrs.version}-MacOSX-universal.dmg";
-    url = "https://downloads.realvnc.com/download/file/viewer.files/${name}";
-    hash = "sha256-nWS7XsAQFcp2uoXXzT+a542Q9vwloZEQHqf4eieKqUA=";
+    name = "RealVNC-Connect-Viewer-${finalAttrs.version}-MacOSX-universal.pkg";
+    url = "https://downloads.realvnc.com/download/file/realvnc-connect-viewer/${name}";
+    hash = "sha256-+7lwjzGTIkAxp+CFb2chlAQ4TTr6EBPqWyQsC1JSVlk=";
   };
-  sourceRoot = ".";
 
-  nativeBuildInputs = [ undmg ];
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  nativeBuildInputs = [
+    gzip
+    xar
+    cpio
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    xar -xf $src
+    gunzip -dc RealVNC-Connect-Viewer-${finalAttrs.version}-MacOSX-universal-comp.pkg/Payload > decompressed.out
+    cat decompressed.out | cpio -it | grep -v '/._' > file-list-no-resource-forks.txt
+    cat decompressed.out | cpio -i -E file-list-no-resource-forks.txt
+
+    runHook postUnpack
+  '';
 
   installPhase = ''
     runHook preInstall
 
     mkdir -p $out/Applications
-    cp -r *.app $out/Applications
+    cp -r Applications/*.app $out/Applications
 
     runHook postInstall
   '';
