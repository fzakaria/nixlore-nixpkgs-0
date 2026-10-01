From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] digital: refactor
Date: Thu, 01 Oct 2026 13:13:20 +0000
Message-ID: <569027.patch.6866f6f2f89c@nixpkgs.nixlore.dev>
In-Reply-To: <569027@nixpkgs.nixlore.dev>
References: <569027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569027/commits/6866f6f2f89cfe42b59ad4f2d582eef2f4b6a9d0
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/digital/package.nix | 83 +++++++++++++----------------
 1 file changed, 37 insertions(+), 46 deletions(-)

diff --git a/pkgs/by-name/di/digital/package.nix b/pkgs/by-name/di/digital/package.nix
index 229ec189f7c4..754d8e5fbfa7 100644
--- a/pkgs/by-name/di/digital/package.nix
+++ b/pkgs/by-name/di/digital/package.nix
@@ -8,50 +8,25 @@
   maven,
 }:
 
-let
+maven.buildMavenPackage (finalAttrs: {
   pname = "digital";
-  pkgDescription = "Digital logic designer and circuit simulator";
   version = "0.31";
-  buildDate = "2024-09-03T14:02:31+02:00"; # v0.31 commit date
 
-  desktopItem = makeDesktopItem {
-    type = "Application";
-    name = pname;
-    desktopName = "Digital";
-    comment = "Easy-to-use digital logic designer and circuit simulator";
-    exec = pname;
-    icon = pname;
-    categories = [
-      "Education"
-      "Electronics"
-    ];
-    mimeTypes = [ "text/x-digital" ];
-    terminal = false;
-    keywords = [
-      "simulator"
-      "digital"
-      "circuits"
-    ];
-  };
-
-  # Use the "no-git-rev" maven profile, which deactivates the plugin that
-  # inspect the .git folder to find the version number we are building, we then
-  # provide that version number manually as a property.
-  # (see https://github.com/hneemann/Digital/issues/289#issuecomment-513721481)
-  # Also use the commit date as a build and output timestamp.
-  mvnParameters = "-Pno-git-rev -Dgit.commit.id.describe=${version} -Dproject.build.outputTimestamp=${buildDate} -DbuildTimestamp=${buildDate}";
-in
-maven.buildMavenPackage rec {
-  inherit pname version jre;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "hneemann";
     repo = "Digital";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-6XaM3U1x/yvoCrkJ2nMtBmj972gCFlWn3F4DM7TLWgw=";
   };
 
-  inherit mvnParameters;
+  # Use the "no-git-rev" maven profile, which deactivates the plugin that
+  # inspect the .git folder to find the version number we are building, we then
+  # provide that version number manually as a property.
+  # (see https://github.com/hneemann/Digital/issues/289#issuecomment-513721481)
+  # Also use the v0.31 commit date as a build and output timestamp.
+  mvnParameters = "-Pno-git-rev -Dgit.commit.id.describe=${finalAttrs.version} -Dproject.build.outputTimestamp=2024-09-03T14:02:31+02:00 -DbuildTimestamp=2024-09-03T14:02:31+02:00";
   mvnHash = "sha256-qFJvpxK6PDmMfeL5fKVHUzK2NRLcQhQ3PJbwv2hYZqY=";
 
   nativeBuildInputs = [
@@ -62,36 +37,52 @@ maven.buildMavenPackage rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin
-    mkdir -p $out/share/java
-
-    classpath=$(find $mvnDeps/.m2 -name "*.jar" -printf ':%h/%f');
-    install -Dm644 target/Digital.jar $out/share/java
+    install -Dm644 -t $out/share/java target/Digital.jar
 
     # Install the lib folder containing 74xx series chips and other component libraries
     # Digital.jar expects to find lib/ in the same directory as the jar file
     cp -r src/main/dig/lib $out/share/java/
 
-    makeWrapper ${jre}/bin/java $out/bin/${pname} \
-      --add-flags "-classpath $out/share/java/${pname}-${version}.jar:''${classpath#:}" \
+    makeWrapper ${lib.getExe jre} $out/bin/digital \
       --add-flags "-jar $out/share/java/Digital.jar"
 
-    install -Dm644 src/main/svg/icon.svg $out/share/icons/hicolor/scalable/apps/${pname}.svg
+    install -Dm644 src/main/svg/icon.svg $out/share/icons/hicolor/scalable/apps/digital.svg
     for size in 16 32 48 64 128; do
-      install -Dm644 src/main/resources/icons/icon"$size".png $out/share/icons/hicolor/"$size"x"$size"/apps/${pname}.png
+      install -Dm644 src/main/resources/icons/icon"$size".png $out/share/icons/hicolor/"$size"x"$size"/apps/digital.png
     done
 
     runHook postInstall
   '';
 
-  desktopItems = [ desktopItem ];
+  desktopItems = [
+    (makeDesktopItem {
+      type = "Application";
+      name = "digital";
+      desktopName = "Digital";
+      comment = "Easy-to-use digital logic designer and circuit simulator";
+      exec = "digital";
+      icon = "digital";
+      categories = [
+        "Education"
+        "Electronics"
+      ];
+      mimeTypes = [ "text/x-digital" ];
+      terminal = false;
+      keywords = [
+        "simulator"
+        "digital"
+        "circuits"
+      ];
+    })
+  ];
 
   meta = {
     homepage = "https://github.com/hneemann/Digital";
-    description = pkgDescription;
+    description = "Digital logic designer and circuit simulator";
+    changelog = "https://github.com/hneemann/Digital/releases/tag/${finalAttrs.src.tag}";
     mainProgram = "digital";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ Dettorer ];
   };
-}
+})
