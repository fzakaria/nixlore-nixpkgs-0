From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shogihome: make use of compound licenses
Date: Thu, 23 Apr 2026 09:16:27 +0000
Message-ID: <512688.patch.7e26aac6fda7@nixpkgs.nixlore.dev>
In-Reply-To: <512688@nixpkgs.nixlore.dev>
References: <512688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512688/commits/7e26aac6fda7173053c4ca1e9d6e8a8a4c80f235
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clarified at:
https://github.com/sunfish-shogi/shogihome/blob/9de74f6f9c7054bac0397e15f550578bbf11bcf6/README.en.md?plain=1#L125-L134
---
 pkgs/by-name/sh/shogihome/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sh/shogihome/package.nix b/pkgs/by-name/sh/shogihome/package.nix
index 1e5cb1add837..5f6f8c0f127b 100644
--- a/pkgs/by-name/sh/shogihome/package.nix
+++ b/pkgs/by-name/sh/shogihome/package.nix
@@ -158,10 +158,12 @@ buildNpmPackage (finalAttrs: {
   meta = {
     description = "Shogi frontend supporting USI engines";
     homepage = "https://sunfish-shogi.github.io/shogihome/";
-    license = with lib.licenses; [
-      mit
-      asl20 # for icons
-    ];
+    license =
+      with lib.licenses;
+      AND [
+        mit
+        asl20 # for icons
+      ];
     maintainers = with lib.maintainers; [
       kachick
     ];
