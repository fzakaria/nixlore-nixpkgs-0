From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] corefonts: use separate phases instead of buildCommand
Date: Mon, 22 Jun 2026 19:34:51 +0000
Message-ID: <534354.patch.966b5d609ed1@nixpkgs.nixlore.dev>
In-Reply-To: <534354@nixpkgs.nixlore.dev>
References: <534354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534354/commits/966b5d609ed166f338d6ae047297411a13bd9747
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corefonts/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/corefonts/package.nix b/pkgs/by-name/co/corefonts/package.nix
index ce3cb273f7f3..9ec938011436 100644
--- a/pkgs/by-name/co/corefonts/package.nix
+++ b/pkgs/by-name/co/corefonts/package.nix
@@ -82,12 +82,16 @@ stdenv.mkDerivation {
     installFonts
   ];
 
-  buildCommand = ''
+  unpackPhase = ''
+    runHook preUnpack
     for i in $exes; do
       cabextract --lowercase $i
     done
     cabextract --lowercase viewer1.cab
+    runHook postUnpack
+  '';
 
+  preInstall = ''
     # rename to more standard names
     # handle broken macOS file-system
     mv andalemo.ttf  Andale_Mono.ttf
@@ -127,11 +131,9 @@ stdenv.mkDerivation {
     mv verdanaz.ttf  Verdana_Bold_Italic.ttf
     mv webdings.ttf  Webdings.ttf.tmp
     mv Webdings.ttf.tmp  Webdings.ttf
+  '';
 
-    # using buildCommand means no phases are run
-    # so we run the function ourselves
-    installFonts
-
+  postInstall = ''
     # Also put the EULA there to be on the safe side.
     cp ${eula} $out/share/fonts/truetype/eula.html
 
