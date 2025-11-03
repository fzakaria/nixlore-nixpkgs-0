From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.libimath: fix build
Date: Mon, 03 Nov 2025 21:26:02 +0000
Message-ID: <458250.patch.50f694ac071f@nixpkgs.nixlore.dev>
In-Reply-To: <458250@nixpkgs.nixlore.dev>
References: <458250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458250/commits/50f694ac071f72a2776ef260411763cbd603eab4
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index f0152970898e..fc66b686e9d8 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -617,6 +617,7 @@ let
     KSgeneral = with pkgs; [ pkg-config ];
     kza = [ pkgs.fftw.dev ];
     leidenAlg = [ pkgs.gmp.dev ];
+    libimath = [ pkgs.cmake ];
     Libra = [ pkgs.gsl ];
     libstable4u = [ pkgs.gsl ];
     heck = with pkgs; [
@@ -2087,6 +2088,10 @@ let
       preConfigure = "patchShebangs configure";
     });
 
+    libimath = old.libimath.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
+    });
+
     RcppParallel = old.RcppParallel.overrideAttrs (attrs: {
       preConfigure = "patchShebangs configure";
     });
