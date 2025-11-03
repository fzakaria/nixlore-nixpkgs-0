From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] rPackages.xactonomial: fix build
Date: Mon, 03 Nov 2025 22:25:20 +0000
Message-ID: <458269.patch.1223d7567b6d@nixpkgs.nixlore.dev>
In-Reply-To: <458269@nixpkgs.nixlore.dev>
References: <458269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458269/commits/1223d7567b6d89c1b0c896bac46a3ff52b7e5720
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 754e19083387..8a5c0c904a57 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -943,6 +943,10 @@ let
     ];
     vdiffr = [ pkgs.libpng.dev ];
     V8 = [ pkgs.nodejs.libv8 ];
+    xactonomial = with pkgs; [
+      cargo
+      rustc
+    ];
     XBRL = with pkgs; [
       zlib
       libxml2.dev
@@ -2133,6 +2137,10 @@ let
       postPatch = "patchShebangs configure";
     });
 
+    xactonomial = old.xactonomial.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
+    });
+
     zoomerjoin = old.zoomerjoin.overrideAttrs (attrs: {
       nativeBuildInputs = [
         pkgs.cargo
