From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heynote: move icon to spec-compliant location
Date: Mon, 02 Mar 2026 20:08:25 +0000
Message-ID: <495934.patch.8e4816a95276@nixpkgs.nixlore.dev>
In-Reply-To: <495934@nixpkgs.nixlore.dev>
References: <495934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495934/commits/8e4816a95276cbc140e468ab84c7ae77186441d1
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heynote/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/heynote/package.nix b/pkgs/by-name/he/heynote/package.nix
index ab0373f53a1b..cd91acf2f49e 100644
--- a/pkgs/by-name/he/heynote/package.nix
+++ b/pkgs/by-name/he/heynote/package.nix
@@ -25,8 +25,8 @@ appimageTools.wrapType2 {
   nativeBuildInputs = [ desktop-file-utils ];
 
   extraInstallCommands = ''
-    mkdir -p $out/share/pixmaps $out/share/licenses/heynote
-    cp ${appimageContents}/heynote.png $out/share/pixmaps/
+    mkdir -p $out/share/licenses/heynote
+    install -D ${appimageContents}/heynote.png -t $out/share/icons/hicolor/512x512/apps
     cp ${appimageContents}/heynote.desktop $out
     # verify binary is present
     stat $out/bin/heynote
