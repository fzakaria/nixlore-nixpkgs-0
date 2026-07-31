From: "Stzx" <silence.m@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fluent-gtk-theme: remove GTK2
Date: Fri, 31 Jul 2026 13:05:57 +0000
Message-ID: <547751.patch.d783e134c8ea@nixpkgs.nixlore.dev>
In-Reply-To: <547751@nixpkgs.nixlore.dev>
References: <547751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547751/commits/d783e134c8ea967290507b3d057e50304a06de6e
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluent-gtk-theme/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/fluent-gtk-theme/package.nix b/pkgs/by-name/fl/fluent-gtk-theme/package.nix
index 5bbc44052e29..2e76fe206f32 100644
--- a/pkgs/by-name/fl/fluent-gtk-theme/package.nix
+++ b/pkgs/by-name/fl/fluent-gtk-theme/package.nix
@@ -3,7 +3,6 @@
   stdenvNoCC,
   fetchFromGitHub,
   gitUpdater,
-  gtk-engine-murrine,
   jdupes,
   sassc,
   themeVariants ? [ ], # default: blue
@@ -73,10 +72,10 @@ lib.checkListOfEnum "${pname}: theme variants"
       sassc
     ];
 
-    propagatedUserEnvPkgs = [ gtk-engine-murrine ];
-
     postPatch = ''
       patchShebangs install.sh
+
+      sed -i '/"$THEME_DIR\/gtk-2.0/d' install.sh
     '';
 
     installPhase = ''
