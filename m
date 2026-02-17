From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transito: comply with freedesktop icon specification
Date: Tue, 17 Feb 2026 11:57:25 +0000
Message-ID: <491372.patch.5ac498be462d@nixpkgs.nixlore.dev>
In-Reply-To: <491372@nixpkgs.nixlore.dev>
References: <491372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491372/commits/5ac498be462d4478e69486aa9f20e1fc79b9a36f
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/transito/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/transito/package.nix b/pkgs/by-name/tr/transito/package.nix
index 1d546087b41e..db5d3856d771 100644
--- a/pkgs/by-name/tr/transito/package.nix
+++ b/pkgs/by-name/tr/transito/package.nix
@@ -45,11 +45,9 @@ buildGoModule (finalAttrs: {
 
   postInstall = ''
     install -Dm644 -t $out/share/applications assets/transito.desktop
-    install -Dm644 -t $out/share/pixmaps assets/transito.png
-    for icon in assets/transito_*.png
-    do
+    for icon in assets/transito_*.png; do
       name=$(basename $icon .png)
-      install -Dm644 -t $out/share/icons/hicolor/''${name#transito_}/apps $icon
+      install -Dm644 $icon $out/share/icons/hicolor/''${name#transito_}/apps/transito.png
     done
   '';
 
