From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tusk: inline let bindings
Date: Tue, 17 Nov 2026 22:08:07 +0000
Message-ID: <589655.patch.2008662c295e@nixpkgs.nixlore.dev>
In-Reply-To: <589655@nixpkgs.nixlore.dev>
References: <589655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589655/commits/2008662c295e8f987009843562ad2d9d89a67c41
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tusk/package.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/tu/tusk/package.nix b/pkgs/by-name/tu/tusk/package.nix
index e25a64dad150..ec5bad88a83b 100644
--- a/pkgs/by-name/tu/tusk/package.nix
+++ b/pkgs/by-name/tu/tusk/package.nix
@@ -5,28 +5,22 @@
   makeDesktopItem,
 }:
 
-let
+appimageTools.wrapType2 rec {
   pname = "tusk";
   version = "0.23.0";
 
-  icon = fetchurl {
-    url = "https://raw.githubusercontent.com/klaussinani/tusk/v${version}/static/Icon.png";
-    sha256 = "1jqclyrjgg6hir45spg75plfmd8k9nrsrzw3plbcg43s5m1qzihb";
-  };
-
   desktopItem = makeDesktopItem {
     name = pname;
     exec = pname;
-    icon = icon;
+    icon = fetchurl {
+      url = "https://raw.githubusercontent.com/klaussinani/tusk/v${version}/static/Icon.png";
+      sha256 = "1jqclyrjgg6hir45spg75plfmd8k9nrsrzw3plbcg43s5m1qzihb";
+    };
     desktopName = pname;
     genericName = "Evernote desktop app";
     categories = [ "Application" ];
   };
 
-in
-appimageTools.wrapType2 rec {
-  inherit pname version;
-
   src = fetchurl {
     url = "https://github.com/klaussinani/tusk/releases/download/v${version}/tusk-${version}-x86_64.AppImage";
     sha256 = "02q7wsnhlyq8z74avflrm7805ny8fzlmsmz4bmafp4b4pghjh5ky";
