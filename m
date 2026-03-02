From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jxplorer: move icon to spec-compliant location
Date: Mon, 02 Mar 2026 21:44:19 +0000
Message-ID: <495981.patch.c1958767eaa9@nixpkgs.nixlore.dev>
In-Reply-To: <495981@nixpkgs.nixlore.dev>
References: <495981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495981/commits/c1958767eaa9354379aa1c5b495338a04daeabf8
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jx/jxplorer/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jx/jxplorer/package.nix b/pkgs/by-name/jx/jxplorer/package.nix
index 960e79584d00..8951d5450758 100644
--- a/pkgs/by-name/jx/jxplorer/package.nix
+++ b/pkgs/by-name/jx/jxplorer/package.nix
@@ -35,9 +35,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
-    install -d "$out/opt/jxplorer" "$out/bin" "$out/share/pixmaps"
+    install -d "$out/opt/jxplorer" "$out/bin"
     cp -r ./. "$out/opt/jxplorer"
-    install -Dm644 images/JX128.png "$out/share/pixmaps/jxplorer.png"
+    install -Dm644 images/JX16.png "$out/share/icons/hicolor/16x16/apps/jxplorer.png"
+    install -Dm644 images/JX32.png "$out/share/icons/hicolor/32x32/apps/jxplorer.png"
+    install -Dm644 images/JX48.png "$out/share/icons/hicolor/48x48/apps/jxplorer.png"
+    install -Dm644 images/JX128.png "$out/share/icons/hicolor/128x128/apps/jxplorer.png"
     runHook postInstall
   '';
 
