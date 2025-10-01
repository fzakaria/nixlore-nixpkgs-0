From: "Peritia" <Peritia@peritia.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nbtexplorer: use wrapProgram
Date: Wed, 01 Oct 2025 06:40:34 +0000
Message-ID: <447651.patch.a1ba36508eb9@nixpkgs.nixlore.dev>
In-Reply-To: <447651@nixpkgs.nixlore.dev>
References: <447651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447651/commits/a1ba36508eb9829e1d576615255468dad310b3a0
X-GitHub-Login: Peritia-System
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nbtexplorer/package.nix | 26 +++++++++----------------
 1 file changed, 9 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/nb/nbtexplorer/package.nix b/pkgs/by-name/nb/nbtexplorer/package.nix
index c7c75dec2900..e052136644cb 100644
--- a/pkgs/by-name/nb/nbtexplorer/package.nix
+++ b/pkgs/by-name/nb/nbtexplorer/package.nix
@@ -6,6 +6,7 @@
   msbuild,
   iconv,
   lib,
+  makeWrapper,
 }:
 stdenv.mkDerivation rec {
   pname = "nbtexplorer";
@@ -20,11 +21,9 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [gtk2];
-
-  nativeBuildInputs = [mono msbuild];
+  nativeBuildInputs = [mono msbuild makeWrapper iconv];
 
   preBuild = ''
-    # Convert vendor files to UTF-8 using iconv
     for f in NBTExplorer/Vendor/Be.Windows.Forms.HexBox/*.cs; do
       iconv -f WINDOWS-1252 -t UTF-8 "$f" > "$f.tmp" && mv "$f.tmp" "$f"
     done
@@ -34,25 +33,18 @@ stdenv.mkDerivation rec {
     msbuild NBTExplorer/NBTExplorer.csproj \
       /p:Configuration=Release \
       /p:UseSharedCompilation=false \
-      /p:CodePage=65001
+      /p:CodePage=65001 \
+      /p:TargetFrameworkVersion=v4.5
   '';
 
   installPhase = ''
     mkdir -p $out/bin
     cp NBTExplorer/bin/Release/NBTExplorer.exe $out/bin/
+    cp NBTExplorer/bin/Release/*.dll $out/bin/
 
-    cat > $out/bin/nbtexplorer <<EOF
-    #!/usr/bin/env bash
-
-    if [ -z "$GTK2_RC_FILES" ] && [ -f "$HOME/.gtkrc-2.0" ]; then
-      export GTK2_RC_FILES="$HOME/.gtkrc-2.0"
-    fi
-
-    export LD_LIBRARY_PATH="${gtk2}/lib:\$LD_LIBRARY_PATH"
-    exec ${mono}/bin/mono "$out/bin/NBTExplorer.exe" "\$@"
-    EOF
-
-    chmod +x $out/bin/nbtexplorer
+    makeWrapper ${mono}/bin/mono $out/bin/nbtexplorer \
+      --add-flags "$out/bin/NBTExplorer.exe" \
+      --prefix LD_LIBRARY_PATH : "${gtk2}/lib"
   '';
 
   meta = with lib; {
@@ -60,6 +52,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/jaquadro/NBTExplorer";
     license = licenses.mit;
     platforms = platforms.unix;
-    maintainers = with maintainers; [Peritia-System];
+    maintainers = with maintainers; [peritia];
   };
 }
