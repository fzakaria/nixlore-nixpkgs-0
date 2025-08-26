From: "Jiatao Liang" <jtliang24@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] artix-games-launcher: init at 2.20
Date: Tue, 26 Aug 2025 22:41:07 +0000
Message-ID: <437315.patch.0eabec273360@nixpkgs.nixlore.dev>
In-Reply-To: <437315@nixpkgs.nixlore.dev>
References: <437315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437315/commits/0eabec273360a9cdf6ca62ab641ac36f2aa2f077
X-GitHub-Login: jtliang24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding package for the Artix Games Launcher into nixpkgs
---
 .../ar/artix-games-launcher/package.nix       | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ar/artix-games-launcher/package.nix

diff --git a/pkgs/by-name/ar/artix-games-launcher/package.nix b/pkgs/by-name/ar/artix-games-launcher/package.nix
new file mode 100644
index 000000000000..35fc2f7218a4
--- /dev/null
+++ b/pkgs/by-name/ar/artix-games-launcher/package.nix
@@ -0,0 +1,35 @@
+{
+  appimageTools,
+  stdenv,
+  fetchurl,
+  lib,
+}:
+let
+  pname = "artix-games-launcher";
+  version = "2.20";
+  src = fetchurl {
+    url = "https://web.archive.org/web/20250924101414/https://launch.artix.com/latest/Artix_Games_Launcher-x86_64.AppImage";
+    hash = "sha256-8eVXOm5g92wErWa6lbTXrCL04MWYlObjonHJk+oUI3E=";
+  };
+  appimageContents = appimageTools.extract {
+    inherit pname version src;
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    mkdir -p $out/share/applications
+    install -m 444 -D ${appimageContents}/ArtixGamesLauncher.desktop $out/share/applications/ArtixGamesLauncher.desktop
+    install -m 444 -D ${appimageContents}/ArtixLogo.png $out/share/icons/ArtixLogo.png
+  '';
+
+  meta = {
+    description = "Launcher for games by Artix Entertainment";
+    homepage = "https://www.artix.com/downloads/artixlauncher";
+    license = lib.licenses.unfree;
+    mainProgram = "artix-game-launcher";
+    maintainers = with lib.maintainers; [ jtliang24 ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
