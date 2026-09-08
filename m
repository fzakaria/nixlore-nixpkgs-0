From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vista-fonts-chs: use installFonts
Date: Tue, 08 Sep 2026 22:02:25 +0000
Message-ID: <561435.patch.646c74a9ab79@nixpkgs.nixlore.dev>
In-Reply-To: <561435@nixpkgs.nixlore.dev>
References: <561435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561435/commits/646c74a9ab79ff2783dc684b573bc8518cdd73ff
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vista-fonts-chs/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/vi/vista-fonts-chs/package.nix b/pkgs/by-name/vi/vista-fonts-chs/package.nix
index bbac976571e5..9c00419c3a89 100644
--- a/pkgs/by-name/vi/vista-fonts-chs/package.nix
+++ b/pkgs/by-name/vi/vista-fonts-chs/package.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   fetchurl,
   cabextract,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -16,7 +17,10 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-saMIBEDTt9Ijv8g1nQHRNTG1ykIbHrCxjzdhhRYYleM=";
   };
 
-  nativeBuildInputs = [ cabextract ];
+  nativeBuildInputs = [
+    cabextract
+    installFonts
+  ];
 
   unpackPhase = ''
     runHook preUnpack
@@ -29,9 +33,6 @@ stdenvNoCC.mkDerivation {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/share/fonts/truetype
-    cp *.ttf $out/share/fonts/truetype
-
     # Set up no-op font configs to override any aliases set up by
     # other packages.
     mkdir -p $out/etc/fonts/conf.d
