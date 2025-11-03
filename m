From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] rPackages.unsum: fix build
Date: Mon, 03 Nov 2025 22:25:19 +0000
Message-ID: <458269.patch.b06259a67da0@nixpkgs.nixlore.dev>
In-Reply-To: <458269@nixpkgs.nixlore.dev>
References: <458269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458269/commits/b06259a67da00bc70d7cd9c48d5188d4b0698c40
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 21b0c235fc08..754e19083387 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -937,6 +937,10 @@ let
     ];
     units = [ pkgs.udunits ];
     unigd = [ pkgs.pkg-config ];
+    unsum = with pkgs; [
+      cargo
+      rustc
+    ];
     vdiffr = [ pkgs.libpng.dev ];
     V8 = [ pkgs.nodejs.libv8 ];
     XBRL = with pkgs; [
@@ -2018,6 +2022,10 @@ let
       ];
     });
 
+    unsum = old.unsum.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
+    });
+
     vapour = old.vapour.overrideAttrs (attrs: {
       configureFlags = [
         "--with-proj-lib=${pkgs.lib.getLib pkgs.proj}/lib"
