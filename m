From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] celestegame: use fetchItchIo for source
Date: Tue, 24 Feb 2026 14:28:30 +0000
Message-ID: <493681.patch.92a61da4b834@nixpkgs.nixlore.dev>
In-Reply-To: <493681@nixpkgs.nixlore.dev>
References: <493681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493681/commits/92a61da4b83475a1b485a43dd0fc5ea3cdfe24c4
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/celestegame/celeste.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ce/celestegame/celeste.nix b/pkgs/by-name/ce/celestegame/celeste.nix
index 351fb2b042f9..2c7900602d20 100644
--- a/pkgs/by-name/ce/celestegame/celeste.nix
+++ b/pkgs/by-name/ce/celestegame/celeste.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenvNoCC,
-  requireFile,
+  fetchItchIo,
   makeWrapper,
   copyDesktopItems,
   makeDesktopItem,
@@ -57,11 +57,11 @@ stdenvNoCC.mkDerivation {
 
   src =
     if overrideSrc == null then
-      # TODO: Replace this with fetchItchIo
-      requireFile {
+      fetchItchIo {
         name = "celeste-linux.zip";
+        gameUrl = downloadPage;
+        upload = "12748042";
         hash = "sha256-phNDBBHb7zwMRaBHT5D0hFEilkx9F31p6IllvLhHQb8=";
-        url = downloadPage;
       }
     else
       overrideSrc;
