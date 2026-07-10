From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] rPackages.png: fix dependencies
Date: Fri, 10 Jul 2026 20:13:00 +0000
Message-ID: <540492.patch.7c86734438aa@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/7c86734438aa97ac9d18d4e3818bd5d7917446a7
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 127d60d3f87d..e44958909424 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -838,7 +838,7 @@ let
     ];
     pdftools = [ pkgs.pkg-config ];
     phytools = [ pkgs.which ];
-    png = [ pkgs.libpng.dev ];
+    png = [ pkgs.libpng ]; # for libpng-config
     protolite = [ pkgs.protobuf ];
     prqlr = with pkgs; [
       cargo
@@ -1425,6 +1425,7 @@ let
       fftw.dev
       libpng.dev
     ];
+    png = [ pkgs.libpng ];
     podkat = with pkgs; [
       zlib.dev
       xz.dev
