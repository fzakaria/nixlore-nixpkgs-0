From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] rPackages.git2r: fix dependencies
Date: Fri, 10 Jul 2026 20:14:24 +0000
Message-ID: <540492.patch.20841bc7dc6f@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/20841bc7dc6f56cd75d24c5135bd2cfedab51642
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index f6934a7fed7a..e26880564673 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -635,13 +635,7 @@ let
     gdtools = [ pkgs.pkg-config ];
     gert = [ pkgs.pkg-config ];
     gglinedensity = [ pkgs.cargo ];
-    git2r = with pkgs; [
-      zlib.dev
-      openssl.dev
-      libssh2.dev
-      libgit2
-      pkg-config
-    ];
+    git2r = [ pkgs.pkg-config ];
     glpkAPI = with pkgs; [
       gmp
       glpk
@@ -1305,6 +1299,7 @@ let
     gert = [ pkgs.libgit2 ];
     gfilogisreg = [ pkgs.gmp.dev ];
     ggiraph = [ pkgs.libpng ];
+    git2r = [ pkgs.libgit2 ];
     gmp = [ pkgs.gmp ];
     gpg = [ pkgs.gpgme ];
     gpuMagic = [ pkgs.ocl-icd ];
