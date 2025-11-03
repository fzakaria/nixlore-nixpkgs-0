From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.libdeflate: fix build
Date: Mon, 03 Nov 2025 21:33:30 +0000
Message-ID: <458255.patch.c225e475aadb@nixpkgs.nixlore.dev>
In-Reply-To: <458255@nixpkgs.nixlore.dev>
References: <458255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458255/commits/c225e475aadb5b1499b9d30bfbc4ed1abe358e6d
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index e9f7fd443a7b..0be67b0a842e 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -598,6 +598,7 @@ let
       cargo
       rustc
     ];
+    libdeflate = [ pkgs.cmake ];
     LOMAR = [ pkgs.gmp.dev ];
     littler = [ pkgs.libdeflate ];
     lpsymphony = with pkgs; [
@@ -2070,6 +2071,11 @@ let
       hardeningDisable = [ "format" ];
     });
 
+    libdeflate = old.libdeflate.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
+    });
+
+
     MANOR = old.MANOR.overrideAttrs (attrs: {
       hardeningDisable = [ "format" ];
     });
