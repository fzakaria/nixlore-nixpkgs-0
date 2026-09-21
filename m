From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/44] sweethome3d: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:53 +0000
Message-ID: <565437.patch.6aea393b9763@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/6aea393b9763984bdf73ca5da82c200eaec1f010
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/sweethome3d/editors.nix | 32 ++++++++++++-------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/misc/sweethome3d/editors.nix b/pkgs/applications/misc/sweethome3d/editors.nix
index 8a9959832da7..4ae8fd62e9d4 100644
--- a/pkgs/applications/misc/sweethome3d/editors.nix
+++ b/pkgs/applications/misc/sweethome3d/editors.nix
@@ -4,6 +4,7 @@
   fetchzip,
   makeWrapper,
   makeDesktopItem,
+  copyDesktopItems,
   jdk,
   ant,
   stripJavaArchivesHook,
@@ -38,21 +39,25 @@ let
         description
         ;
       exec = sweetExec module;
-      editorItem = makeDesktopItem {
-        inherit exec desktopName;
-        name = pname;
-        comment = description;
-        genericName = "Computer Aided (Interior) Design";
-        categories = [
-          "Graphics"
-          "2DGraphics"
-          "3DGraphics"
-        ];
-      };
+
+      desktopItems = [
+        (makeDesktopItem {
+          inherit exec desktopName;
+          name = pname;
+          comment = description;
+          genericName = "Computer Aided (Interior) Design";
+          categories = [
+            "Graphics"
+            "2DGraphics"
+            "3DGraphics"
+          ];
+        })
+      ];
 
       nativeBuildInputs = [
         makeWrapper
         stripJavaArchivesHook
+        copyDesktopItems
       ];
       buildInputs = [
         ant
@@ -78,13 +83,16 @@ let
       '';
 
       installPhase = ''
+        runHook preInstall
+
         mkdir -p $out/bin
         mkdir -p $out/share/{java,applications}
         cp ${module}-${version}.jar $out/share/java/.
-        cp "${editorItem}/share/applications/"* $out/share/applications
         makeWrapper ${jdk}/bin/java $out/bin/$exec \
           --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS:${gtk3.out}/share:${gsettings-desktop-schemas}/share:$out/share:$GSETTINGS_SCHEMAS_PATH" \
           --add-flags "-jar $out/share/java/${module}-${version}.jar -d${toString stdenv.hostPlatform.parsed.cpu.bits}"
+
+        runHook postInstall
       '';
 
       dontStrip = true;
