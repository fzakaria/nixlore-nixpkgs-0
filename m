From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rambox: sync desktop file with the one shipped in the AppImage
Date: Thu, 03 Dec 2026 15:20:36 +0000
Message-ID: <597084.patch.525fd528b6c9@nixpkgs.nixlore.dev>
In-Reply-To: <597084@nixpkgs.nixlore.dev>
References: <597084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597084/commits/525fd528b6c98c4fa71746f7f0e195d3d96b7a57
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rambox/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/rambox/package.nix b/pkgs/by-name/ra/rambox/package.nix
index a4f54add4e06..56b69b835812 100644
--- a/pkgs/by-name/ra/rambox/package.nix
+++ b/pkgs/by-name/ra/rambox/package.nix
@@ -17,9 +17,12 @@ appimageTools.wrapType2 rec {
   desktopItem = makeDesktopItem {
     desktopName = "Rambox";
     name = "rambox";
-    exec = "rambox";
+    comment = "Workspace manager";
+    exec = "rambox %U";
     icon = "rambox";
     categories = [ "Network" ];
+    mimeTypes = [ "x-scheme-handler/rambox" ];
+    startupWMClass = "rambox";
   };
 
   appimageContents = appimageTools.extract {
