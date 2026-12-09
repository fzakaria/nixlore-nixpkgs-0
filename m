From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rPackages.gdscloud: add missing build inputs
Date: Wed, 09 Dec 2026 22:04:58 +0000
Message-ID: <600046.patch.ba5627be7050@nixpkgs.nixlore.dev>
In-Reply-To: <600046@nixpkgs.nixlore.dev>
References: <600046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600046/commits/ba5627be7050b1d93d6f0c8da1ddd6ea8ffbda78
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 7c187642364b..6585570e6f01 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -797,6 +797,7 @@ let
       pkg-config
       gdal # for gdal-config
     ];
+    gdscloud = [ pkgs.curl ];
     gdtools = [ pkgs.pkg-config ];
     gert = [ pkgs.pkg-config ];
     gglinedensity = [ pkgs.cargo ];
@@ -1597,6 +1598,10 @@ let
       sqlite
     ];
     gdalraster = [ pkgs.proj ];
+    gdscloud = with pkgs; [
+      curl
+      openssl
+    ];
     gdtools =
       with pkgs;
       [
