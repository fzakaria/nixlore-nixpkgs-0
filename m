From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] srb2: move icon to spec-compliant location
Date: Mon, 02 Mar 2026 11:35:03 +0000
Message-ID: <495802.patch.3fb426b56bab@nixpkgs.nixlore.dev>
In-Reply-To: <495802@nixpkgs.nixlore.dev>
References: <495802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495802/commits/3fb426b56bab49fb1276067d3b045327c2be72e1
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/srb2/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sr/srb2/package.nix b/pkgs/by-name/sr/srb2/package.nix
index 0a9567759ff9..7a716d2e6140 100644
--- a/pkgs/by-name/sr/srb2/package.nix
+++ b/pkgs/by-name/sr/srb2/package.nix
@@ -99,12 +99,10 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin $out/share/applications $out/share/pixmaps $out/share/icons
-
+    mkdir -p $out/bin $out/share/applications
     copyDesktopItems
 
-    cp ../srb2.png $out/share/pixmaps/.
-    cp ../srb2.png $out/share/icons/.
+    install -D ../srb2.png -t $out/share/icons/hicolor/256x256/apps
 
     cp bin/lsdlsrb2 $out/bin/srb2
     wrapProgram $out/bin/srb2 --set SRB2WADDIR "${finalAttrs.assets}/share/srb2"
