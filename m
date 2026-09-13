From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dejavu-fonts: use installFonts hook
Date: Sun, 13 Sep 2026 03:48:31 +0000
Message-ID: <562763.patch.73e5de6541a8@nixpkgs.nixlore.dev>
In-Reply-To: <562763@nixpkgs.nixlore.dev>
References: <562763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562763/commits/73e5de6541a84c49fe0f5f01694eebfe9397ba7e
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/dejavu-fonts/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/dejavu-fonts/default.nix b/pkgs/data/fonts/dejavu-fonts/default.nix
index e7998696db04..c69d6ef9b6b7 100644
--- a/pkgs/data/fonts/dejavu-fonts/default.nix
+++ b/pkgs/data/fonts/dejavu-fonts/default.nix
@@ -5,6 +5,7 @@
   fontforge,
   perl,
   perlPackages,
+  installFonts,
 }:
 
 let
@@ -38,6 +39,7 @@ let
       perl
       perlPackages.IOString
       perlPackages.FontTTF
+      installFonts
     ];
 
     src = fetchFromGitHub {
@@ -48,11 +50,13 @@ let
     };
 
     buildFlags = [ "full-ttf" ];
+    installPhase = ''
+      runHook preInstall
+      runHook postInstall
+    '';
 
     preBuild = "patchShebangs scripts";
 
-    installPhase = "install -m444 -Dt $out/share/fonts/truetype build/*.ttf";
-
     inherit meta;
   };
 
