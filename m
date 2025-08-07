From: "Anna Aurora" <anna@annaaurora.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] peazip: refactored installPhase and fixed #429532 (localization)
Date: Thu, 07 Aug 2025 12:05:35 +0000
Message-ID: <431728.patch.b5413d170746@nixpkgs.nixlore.dev>
In-Reply-To: <431728@nixpkgs.nixlore.dev>
References: <431728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431728/commits/b5413d170746a264c3d54768897e3db5ff24bd62
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/peazip/package.nix | 29 +++++++++++++++++------------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/pe/peazip/package.nix b/pkgs/by-name/pe/peazip/package.nix
index 1812b8942c0f..02ae4276f8ad 100644
--- a/pkgs/by-name/pe/peazip/package.nix
+++ b/pkgs/by-name/pe/peazip/package.nix
@@ -68,19 +68,22 @@ stdenv.mkDerivation rec {
     runHook preInstall
 
     install -D dev/{pea,peazip} -t $out/lib/peazip
-    wrapProgram $out/lib/peazip/peazip --prefix PATH : ${
-      lib.makeBinPath [
-        _7z
-        brotli
-        upx
-        zpaq
-        zstd
-      ]
-    }
     mkdir -p $out/bin
-    ln -s $out/lib/peazip/{pea,peazip} $out/bin/
-
-    mkdir -p $out/share/peazip $out/lib/peazip/res/share
+    makeWrapper $out/lib/peazip/peazip $out/bin/peazip \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          _7z
+          brotli
+          upx
+          zpaq
+          zstd
+        ]
+      } \
+      ''${qtWrapperArgs[@]} # putting this here as to not have double wrapping
+    makeWrapper $out/lib/peazip/pea $out/bin/pea \
+      ''${qtWrapperArgs[@]} # putting this here as to not have double wrapping
+
+    mkdir -p $out/share/peazip $out/lib/peazip/res
     ln -s $out/share/peazip $out/lib/peazip/res/share
     cp -r res/share/{icons,lang,themes,presets} $out/share/peazip/
     # Install desktop entries
@@ -102,6 +105,8 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  dontWrapQtApps = true;
+
   meta = {
     description = "File and archive manager";
     longDescription = ''
