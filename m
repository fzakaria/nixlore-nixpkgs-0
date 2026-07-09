From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/42] rPackages.openssl: fix dependencies
Date: Thu, 09 Jul 2026 14:50:03 +0000
Message-ID: <540016.patch.c907e35c485f@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/c907e35c485f3a851db2fe5434acd787edf7f673
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 6eab5ac8fdd5..8a9902741a68 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1262,7 +1262,6 @@ let
     mwaved = [ pkgs.pkg-config ];
     nloptr = [ pkgs.nlopt ];
     odbc = [ pkgs.unixodbc ];
-    openssl = [ pkgs.pkg-config ];
     otelsdk = with pkgs; [
       protobuf
       zlib.dev
@@ -2581,9 +2580,6 @@ let
     });
 
     openssl = old.openssl.overrideAttrs (attrs: {
-      preConfigure = ''
-        patchShebangs configure
-      '';
       env = (attrs.env or { }) // {
         PKGCONFIG_CFLAGS = "-I${pkgs.openssl.dev}/include";
         PKGCONFIG_LIBS = "-Wl,-rpath,${lib.getLib pkgs.openssl}/lib -L${lib.getLib pkgs.openssl}/lib -lssl -lcrypto";
