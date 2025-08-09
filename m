From: "Anna Aurora" <anna@annaaurora.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] structorizer: added gappsWrapperArgs
Date: Sat, 09 Aug 2025 12:41:49 +0000
Message-ID: <432244.patch.084f3f616aa6@nixpkgs.nixlore.dev>
In-Reply-To: <432244@nixpkgs.nixlore.dev>
References: <432244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432244/commits/084f3f616aa65766945d923d742a91a47e7bfe1d
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reason for change: When testing the program, an GTK error occured in the commandline, it
couldn't find an Adwaita icon.
---
 pkgs/by-name/st/structorizer/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/structorizer/package.nix b/pkgs/by-name/st/structorizer/package.nix
index 830dd992f156..d627415c4b62 100644
--- a/pkgs/by-name/st/structorizer/package.nix
+++ b/pkgs/by-name/st/structorizer/package.nix
@@ -5,6 +5,7 @@
   jdk11,
   makeDesktopItem,
   makeWrapper,
+  wrapGAppsHook3,
   copyDesktopItems,
   nix-update-script,
 }:
@@ -55,6 +56,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     jdk11
     makeWrapper
+    wrapGAppsHook3
     copyDesktopItems
   ];
 
@@ -85,7 +87,8 @@ stdenv.mkDerivation rec {
     install -D ${pname}.jar -t $out/share/java/
       makeWrapper ${jdk11}/bin/java $out/bin/${pname} \
       --add-flags "-jar $out/share/java/${pname}.jar" \
-      --prefix _JAVA_OPTIONS " " "-Dawt.useSystemAAFontSettings=gasp"
+      --prefix _JAVA_OPTIONS " " "-Dawt.useSystemAAFontSettings=gasp" \
+      ''${gappsWrapperArgs[@]}
 
     cat << EOF > $out/share/mime/packages/structorizer.xml
     <?xml version="1.0" encoding="UTF-8"?>
@@ -107,6 +110,8 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  dontWrapGApps = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
