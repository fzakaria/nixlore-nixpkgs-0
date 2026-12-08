From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.glpsol: fix build
Date: Tue, 08 Dec 2026 10:40:53 +0000
Message-ID: <599176.patch.8d77c7b2d8f9@nixpkgs.nixlore.dev>
In-Reply-To: <599176@nixpkgs.nixlore.dev>
References: <599176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599176/commits/8d77c7b2d8f9693adfa14bf2d75e350fa565aed9
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3c1163538ad5..0766171a3415 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -782,6 +782,7 @@ let
     ];
     git2r = [ pkgs.pkg-config ];
     glpkAPI = [ pkgs.glpk ]; # detects prefix from glpsol binary
+    glpsol = [ pkgs.pkg-config ];
     gridmicrotex = [ pkgs.pkg-config ];
     gsl = [ pkgs.gsl ]; # for gsl-config
     gslnls = [ pkgs.gsl ]; # for gsl-config
@@ -1548,6 +1549,10 @@ let
     ggiraph = [ pkgs.libpng ];
     git2r = [ pkgs.libgit2 ];
     glpkAPI = [ pkgs.gmp ];
+    glpsol = with pkgs; [
+      glpk
+      gmp
+    ];
     gmapR = [ pkgs.zlib ];
     gmp = [ pkgs.gmp ];
     gpg = [ pkgs.gpgme ];
