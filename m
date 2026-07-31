From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] colloid-gtk-theme: remove gtk-2
Date: Fri, 31 Jul 2026 14:59:51 +0000
Message-ID: <547790.patch.6a2ec38afa8c@nixpkgs.nixlore.dev>
In-Reply-To: <547790@nixpkgs.nixlore.dev>
References: <547790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547790/commits/6a2ec38afa8c8c532ae034d026f0806663a9c2b5
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/colloid-gtk-theme/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/colloid-gtk-theme/package.nix b/pkgs/by-name/co/colloid-gtk-theme/package.nix
index 79d6bd2c1687..02eb548b8cb5 100644
--- a/pkgs/by-name/co/colloid-gtk-theme/package.nix
+++ b/pkgs/by-name/co/colloid-gtk-theme/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  gtk-engine-murrine,
   jdupes,
   sassc,
   themeVariants ? [ ], # default: blue
@@ -70,12 +69,10 @@ lib.checkListOfEnum "colloid-gtk-theme: theme variants"
       sassc
     ];
 
-    propagatedUserEnvPkgs = [
-      gtk-engine-murrine
-    ];
-
     postPatch = ''
       patchShebangs install.sh
+
+      sed -i '/"$THEME_DIR\/gtk-2.0/d' install.sh
     '';
 
     installPhase = ''
