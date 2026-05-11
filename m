From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tex-gyre: use installFonts hook
Date: Mon, 11 May 2026 10:52:20 +0000
Message-ID: <519004.patch.4905d984c6f1@nixpkgs.nixlore.dev>
In-Reply-To: <519004@nixpkgs.nixlore.dev>
References: <519004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519004/commits/4905d984c6f105c0fe2db9b10bcba9e8742ea488
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/tex-gyre/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/data/fonts/tex-gyre/default.nix b/pkgs/data/fonts/tex-gyre/default.nix
index 444b58067b82..cb0300e1b0d8 100644
--- a/pkgs/data/fonts/tex-gyre/default.nix
+++ b/pkgs/data/fonts/tex-gyre/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
 let
@@ -17,13 +18,9 @@ let
         inherit hash;
       };
 
-      installPhase = ''
-        runHook preInstall
-
-        install -Dm644 -t $out/share/fonts/opentype *.otf
-
-        runHook postInstall
-      '';
+      nativeBuildInputs = [
+        installFonts
+      ];
 
       meta = {
         description = "TeX Gyre ${variant} font family";
