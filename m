From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] font{adobe{,utopia},bh{,lucidatypewriter},bitstream}100dpi: rename references and deprecate aliases
Date: Wed, 04 Feb 2026 17:47:08 +0000
Message-ID: <486994.patch.2d91647d76d6@nixpkgs.nixlore.dev>
In-Reply-To: <486994@nixpkgs.nixlore.dev>
References: <486994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486994/commits/2d91647d76d668f88ef5f0480f88a8f0393c7807
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/x3/x3270/package.nix | 20 ++++++++++----------
 pkgs/top-level/aliases.nix        |  5 +++++
 pkgs/top-level/all-packages.nix   |  5 -----
 3 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/x3/x3270/package.nix b/pkgs/by-name/x3/x3270/package.nix
index 997349a24bc1..d3e9c89bbad3 100644
--- a/pkgs/by-name/x3/x3270/package.nix
+++ b/pkgs/by-name/x3/x3270/package.nix
@@ -11,11 +11,11 @@
   libXmu,
   bdftopcf,
   mkfontdir,
-  fontadobe100dpi,
-  fontadobeutopia100dpi,
-  fontbh100dpi,
-  fontbhlucidatypewriter100dpi,
-  fontbitstream100dpi,
+  font-adobe-100dpi,
+  font-adobe-utopia-100dpi,
+  font-bh-100dpi,
+  font-bh-lucidatypewriter-100dpi,
+  font-bitstream-100dpi,
   tcl,
   ncurses,
   openssl,
@@ -73,11 +73,11 @@ stdenv.mkDerivation (finalAttrs: {
     libXmu
     bdftopcf
     mkfontdir
-    fontadobe100dpi
-    fontadobeutopia100dpi
-    fontbh100dpi
-    fontbhlucidatypewriter100dpi
-    fontbitstream100dpi
+    font-adobe-100dpi
+    font-adobe-utopia-100dpi
+    font-bh-100dpi
+    font-bh-lucidatypewriter-100dpi
+    font-bitstream-100dpi
     tcl
     ncurses
     expat
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 70cfdeb0ebca..19603a24534e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -669,15 +669,20 @@ mapAliases {
   fmsynth = throw "'fmsynth' has been removed as it was broken and unmaintained both upstream and in nixpkgs."; # Added 2025-09-01
   follow = warnAlias "follow has been renamed to folo" folo; # Added 2025-05-18
   fontadobe75dpi = font-adobe-75dpi; # Added 2026-01-19
+  fontadobe100dpi = font-adobe-100dpi; # Added 2026-02-04
   fontadobeutopia75dpi = font-adobe-utopia-75dpi; # Added 2026-01-19
+  fontadobeutopia100dpi = font-adobe-utopia-100dpi; # Added 2026-02-04
   fontadobeutopiatype1 = font-adobe-utopia-type1; # Added 2026-01-19
   fontalias = font-alias; # Added 2026-01-19
   fontarabicmisc = font-arabic-misc; # Added 2026-01-19
   fontbh75dpi = font-bh-75dpi; # Added 2026-01-19
+  fontbh100dpi = font-bh-100dpi; # Added 2026-02-04
   fontbhlucidatypewriter75dpi = font-bh-lucidatypewriter-75dpi; # Added 2026-01-19
+  fontbhlucidatypewriter100dpi = font-bh-lucidatypewriter-100dpi; # Added 2026-02-04
   fontbhttf = font-bh-ttf; # Added 2026-01-19
   fontbhtype1 = font-bh-type1; # Added 2026-01-19
   fontbitstream75dpi = font-bitstream-75dpi; # Added 2026-01-19
+  fontbitstream100dpi = font-bitstream-100dpi; # Added 2026-02-04
   fontbitstreamspeedo = throw "Bitstream Speedo is an obsolete font format that hasn't been supported by Xorg since 2005"; # added 2025-09-24
   fontbitstreamtype1 = font-bitstream-type1; # Added 2026-01-19
   fontcronyxcyrillic = font-cronyx-cyrillic; # Added 2026-01-19
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 751fafe2c40c..671dcdd2f898 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8822,11 +8822,6 @@ with pkgs;
 
   virtualenv-clone = with python3Packages; toPythonApplication virtualenv-clone;
 
-  fontadobe100dpi = font-adobe-100dpi;
-  fontadobeutopia100dpi = font-adobe-utopia-100dpi;
-  fontbh100dpi = font-bh-100dpi;
-  fontbhlucidatypewriter100dpi = font-bh-lucidatypewriter-100dpi;
-  fontbitstream100dpi = font-bitstream-100dpi;
   fontutil = font-util;
   libAppleWM = libapplewm;
   libFS = libfs;
