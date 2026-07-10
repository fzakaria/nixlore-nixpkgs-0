From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] rPackages.fftwtools: fix dependencies
Date: Fri, 10 Jul 2026 20:13:20 +0000
Message-ID: <540492.patch.e2535eb61e7c@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/e2535eb61e7c494e8302a24f660c516bcb25879e
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 921fdc559389..01083e7fa9c2 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -671,10 +671,7 @@ let
       rustc
     ];
     fftw = [ pkgs.pkg-config ];
-    fftwtools = with pkgs; [
-      fftw.dev
-      pkg-config
-    ];
+    fftwtools = [ pkgs.pkg-config ];
     fingerPro = [ pkgs.gsl ];
     fio = with pkgs; [
       cargo
@@ -1284,6 +1281,7 @@ let
     ];
     excursions = [ pkgs.gsl ];
     fftw = [ pkgs.fftw ];
+    fftwtools = [ pkgs.fftw ];
     flan = [ pkgs.gsl ];
     flowWorkspace = [ pkgs.zlib.dev ];
     fs = [ pkgs.libuv ];
