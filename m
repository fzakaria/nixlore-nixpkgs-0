From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/82] rPackages.xactonomial: fix build
Date: Fri, 31 Oct 2025 23:06:22 +0000
Message-ID: <457385.patch.1223d7567b6d@nixpkgs.nixlore.dev>
In-Reply-To: <457385@nixpkgs.nixlore.dev>
References: <457385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457385/commits/1223d7567b6d89c1b0c896bac46a3ff52b7e5720
X-GitHub-Login: jbedo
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
