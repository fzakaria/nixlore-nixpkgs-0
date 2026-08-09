From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wheelwizard: add desktop file icon
Date: Sun, 09 Aug 2026 22:13:36 +0000
Message-ID: <550919.patch.6fe1bd997428@nixpkgs.nixlore.dev>
In-Reply-To: <550919@nixpkgs.nixlore.dev>
References: <550919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550919/commits/6fe1bd997428adf76614a0aed01747cd397c7078
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/wheelwizard/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wh/wheelwizard/package.nix b/pkgs/by-name/wh/wheelwizard/package.nix
index 4233249b2fa8..5a878be2d836 100644
--- a/pkgs/by-name/wh/wheelwizard/package.nix
+++ b/pkgs/by-name/wh/wheelwizard/package.nix
@@ -56,6 +56,7 @@ buildDotnetModule (finalAttrs: {
       --prefix PATH : ${lib.makeBinPath [ finalAttrs.dotnet-runtime ]}
 
     install -D $desktopItem/share/applications/* -t $out/share/applications
+    install -Dm444 Flatpak/io.github.TeamWheelWizard.WheelWizard.png $out/share/icons/hicolor/256x256/apps/io.github.TeamWheelWizard.WheelWizard.png
 
     runHook postInstall
   '';
@@ -67,6 +68,7 @@ buildDotnetModule (finalAttrs: {
   desktopItem = makeDesktopItem {
     name = "wheelwizard";
     exec = "WheelWizard";
+    icon = "io.github.TeamWheelWizard.WheelWizard";
     comment = "WheelWizard, Retro Rewind Launcher";
     desktopName = "Wheel Wizard";
     categories = [ "Game" ];
