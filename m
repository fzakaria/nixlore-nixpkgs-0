From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wheelwizard: use upstream desktop files
Date: Sun, 09 Aug 2026 22:13:37 +0000
Message-ID: <550919.patch.95b290f35296@nixpkgs.nixlore.dev>
In-Reply-To: <550919@nixpkgs.nixlore.dev>
References: <550919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550919/commits/95b290f352960de27fc1f46de381cd1400a7d21b
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/wheelwizard/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/wh/wheelwizard/package.nix b/pkgs/by-name/wh/wheelwizard/package.nix
index 5a878be2d836..a2717a9130b4 100644
--- a/pkgs/by-name/wh/wheelwizard/package.nix
+++ b/pkgs/by-name/wh/wheelwizard/package.nix
@@ -4,7 +4,6 @@
   desktop-file-utils,
   dotnetCorePackages,
   fetchFromGitHub,
-  makeDesktopItem,
   makeWrapper,
   avalonia,
   # Runtime dependencies
@@ -55,7 +54,8 @@ buildDotnetModule (finalAttrs: {
     makeWrapper $out/lib/wheelwizard/WheelWizard $out/bin/WheelWizard \
       --prefix PATH : ${lib.makeBinPath [ finalAttrs.dotnet-runtime ]}
 
-    install -D $desktopItem/share/applications/* -t $out/share/applications
+    install -Dm444 Flatpak/io.github.TeamWheelWizard.WheelWizard.desktop -t $out/share/applications
+    install -Dm444 Flatpak/io.github.TeamWheelWizard.WheelWizard-url-handler.desktop -t $out/share/applications
     install -Dm444 Flatpak/io.github.TeamWheelWizard.WheelWizard.png $out/share/icons/hicolor/256x256/apps/io.github.TeamWheelWizard.WheelWizard.png
 
     runHook postInstall
@@ -65,15 +65,6 @@ buildDotnetModule (finalAttrs: {
     rm $out/bin/*.{so,dylib}
   '';
 
-  desktopItem = makeDesktopItem {
-    name = "wheelwizard";
-    exec = "WheelWizard";
-    icon = "io.github.TeamWheelWizard.WheelWizard";
-    comment = "WheelWizard, Retro Rewind Launcher";
-    desktopName = "Wheel Wizard";
-    categories = [ "Game" ];
-  };
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
