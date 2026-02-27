From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] firefly-desktop: move icon to spec-compliant location
Date: Fri, 27 Feb 2026 08:34:51 +0000
Message-ID: <494636.patch.1707bbd6f331@nixpkgs.nixlore.dev>
In-Reply-To: <494636@nixpkgs.nixlore.dev>
References: <494636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494636/commits/1707bbd6f3312d9c6271eb5ec0aad104c48c80dc
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firefly-desktop/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/firefly-desktop/package.nix b/pkgs/by-name/fi/firefly-desktop/package.nix
index 1e0c4175d153..ac807486d695 100644
--- a/pkgs/by-name/fi/firefly-desktop/package.nix
+++ b/pkgs/by-name/fi/firefly-desktop/package.nix
@@ -20,12 +20,11 @@ appimageTools.wrapType2 {
   extraPkgs = pkgs: [ pkgs.libsecret ];
 
   extraInstallCommands = ''
-    mkdir -p $out/share/applications $out/share/pixmaps
-    cp ${appimageContents}/desktop.desktop $out/share/applications/firefly-desktop.desktop
+    install -D ${appimageContents}/desktop.desktop $out/share/applications/firefly-desktop.desktop
     substituteInPlace $out/share/applications/firefly-desktop.desktop \
       --replace 'Exec=AppRun' 'Exec=firefly-desktop' \
       --replace 'Icon=desktop' 'Icon=firefly-desktop'
-    cp ${appimageContents}/desktop.png $out/share/pixmaps/firefly-desktop.png
+    install -D ${appimageContents}/desktop.png $out/share/icons/firefly-desktop.png
   '';
 
   meta = {
