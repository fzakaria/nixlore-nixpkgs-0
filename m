From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alacritty-graphics: Make afh a maintainer
Date: Sat, 25 Oct 2025 18:19:54 +0000
Message-ID: <455603.patch.41172b3f6718@nixpkgs.nixlore.dev>
In-Reply-To: <455603@nixpkgs.nixlore.dev>
References: <455603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455603/commits/41172b3f6718f17c96aa0ad76ff6aa3446cb01d3
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alacritty/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/al/alacritty/package.nix b/pkgs/by-name/al/alacritty/package.nix
index fb0e5ce3bc96..e84329a308d5 100644
--- a/pkgs/by-name/al/alacritty/package.nix
+++ b/pkgs/by-name/al/alacritty/package.nix
@@ -151,10 +151,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
         "https://github.com/ayosec/alacritty";
     license = lib.licenses.asl20;
     mainProgram = "alacritty";
-    maintainers = with lib.maintainers; [
-      Br1ght0ne
-      rvdp
-    ];
+    maintainers =
+      with lib.maintainers;
+      if !withGraphics then
+        [
+          Br1ght0ne
+          rvdp
+        ]
+      else
+        [
+          afh
+        ];
     platforms = lib.platforms.unix;
     changelog =
       if !withGraphics then
