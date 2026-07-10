From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] rPackages.cpp11bigwig: fix dependencies
Date: Fri, 10 Jul 2026 20:14:08 +0000
Message-ID: <540492.patch.4b310818573c@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/4b310818573c54e4f0d5adaeaf1fda4f253ad634
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 9fb8e2089bf7..2d0446855a40 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -578,10 +578,7 @@ let
     clarabel = [ pkgs.cargo ];
     cld3 = [ pkgs.protobuf ];
     clustermq = [ pkgs.pkg-config ];
-    cpp11bigwig = with pkgs; [
-      zlib.dev
-      curl.dev
-    ];
+    cpp11bigwig = [ pkgs.curl ]; # for curl-config
     cpp11qpdf = with pkgs; [
       zlib.dev
       libjpeg
@@ -1251,6 +1248,7 @@ let
     cld3 = [ pkgs.protobuf ];
     clustermq = [ pkgs.zeromq ];
     coga = [ pkgs.gsl.dev ];
+    cpp11bigwig = [ pkgs.zlib ];
     crandep = [ pkgs.gsl ];
     csaw = with pkgs; [
       zlib.dev
