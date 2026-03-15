From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] tex-gyre: use installFonts hook
Date: Sun, 15 Mar 2026 11:02:23 +0000
Message-ID: <500040.patch.02e03dd8a208@nixpkgs.nixlore.dev>
In-Reply-To: <500040@nixpkgs.nixlore.dev>
References: <500040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500040/commits/02e03dd8a2089f1c03cafa178b190a7ad2865cc8
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/tex-gyre/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/data/fonts/tex-gyre/default.nix b/pkgs/data/fonts/tex-gyre/default.nix
index 5a972b0e3309..268ee4f14903 100644
--- a/pkgs/data/fonts/tex-gyre/default.nix
+++ b/pkgs/data/fonts/tex-gyre/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchzip,
+  installFonts,
 }:
 
 let
@@ -23,12 +24,9 @@ let
         inherit sha256;
       };
 
-      installPhase = ''
-        mkdir -p $out/share/fonts/opentype/
-        # Pagella & Adventor are not flat archives
-        test -d "${abbreviation}${version}otf" && cd "${abbreviation}${version}otf"
-        cp -v *.otf $out/share/fonts/opentype/
-      '';
+      nativeBuildInputs = [
+        installFonts
+      ];
 
       outputHashAlgo = "sha256";
       outputHashMode = "recursive";
