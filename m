From: "cristhalt" <203342643+cristhalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] colloid-icon-theme: 2025-02-09 -> 2025-07-19
Date: Thu, 02 Oct 2025 20:38:21 +0000
Message-ID: <448072.patch.6ac4ea18c469@nixpkgs.nixlore.dev>
In-Reply-To: <448072@nixpkgs.nixlore.dev>
References: <448072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448072/commits/6ac4ea18c4692412ff78a422e8224103905d73f6
X-GitHub-Login: cristhalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/colloid-icon-theme/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/colloid-icon-theme/package.nix b/pkgs/by-name/co/colloid-icon-theme/package.nix
index 1713fcd89b54..4a3b12bb04f1 100644
--- a/pkgs/by-name/co/colloid-icon-theme/package.nix
+++ b/pkgs/by-name/co/colloid-icon-theme/package.nix
@@ -5,7 +5,7 @@
   gitUpdater,
   gtk3,
   hicolor-icon-theme,
-  jdupes,
+  rmlint,
   schemeVariants ? [ ],
   colorVariants ? [ ], # default is blue
 }:
@@ -44,18 +44,18 @@ lib.checkListOfEnum "colloid-icon-theme: scheme variants"
   stdenvNoCC.mkDerivation
   rec {
     inherit pname;
-    version = "2025-02-09";
+    version = "2025-07-19";
 
     src = fetchFromGitHub {
       owner = "vinceliuice";
       repo = "colloid-icon-theme";
       rev = version;
-      hash = "sha256-x2SSaIkKm1415avO7R6TPkpghM30HmMdjMFUUyPWZsk=";
+      hash = "sha256-CzFEMY3oJE3sHdIMQQi9qizG8jKo72gR8FlVK0w0p74=";
     };
 
     nativeBuildInputs = [
       gtk3
-      jdupes
+      rmlint
     ];
 
     propagatedBuildInputs = [
@@ -81,7 +81,14 @@ lib.checkListOfEnum "colloid-icon-theme: scheme variants"
         ${lib.optionalString (colorVariants != [ ]) ("--theme " + builtins.toString colorVariants)} \
         --dest $out/share/icons
 
-      jdupes --quiet --link-soft --recurse $out/share
+      # Deduplicate files and remove broken symlinks
+      rmlint --types="duplicates,badlinks" \
+              --config=sh:handler=symlink \
+              --output=sh:$TMPDIR/rmlint.sh \
+              $out/share
+      if [ -f "$TMPDIR/rmlint.sh" ]; then
+        sh $TMPDIR/rmlint.sh -d -q
+      fi
 
       runHook postInstall
     '';
