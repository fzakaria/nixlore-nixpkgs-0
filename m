From: "preprocessor" <5649544+preprocessor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smc-manjari: use installFonts
Date: Sun, 06 Sep 2026 16:49:17 +0000
Message-ID: <560601.patch.0bf733b8d35a@nixpkgs.nixlore.dev>
In-Reply-To: <560601@nixpkgs.nixlore.dev>
References: <560601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560601/commits/0bf733b8d35a913684d524de211fe1a2cfad65f5
X-GitHub-Login: preprocessor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smc-manjari/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sm/smc-manjari/package.nix b/pkgs/by-name/sm/smc-manjari/package.nix
index d8e88e2e24e2..7bdd4b065cd7 100644
--- a/pkgs/by-name/sm/smc-manjari/package.nix
+++ b/pkgs/by-name/sm/smc-manjari/package.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   fetchFromGitLab,
   python3Packages,
+  installFonts,
   gnumake,
   truetype ? false,
 }:
@@ -22,21 +23,16 @@ stdenvNoCC.mkDerivation rec {
   nativeBuildInputs = [
     gnumake
     python3Packages.fontmake
+    installFonts
   ];
 
   buildFlags = [ "otf" ] ++ lib.optional truetype "ttf";
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm444 -t $out/share/fonts/opentype build/*.otf
-    ${lib.optionalString truetype "install -Dm444 -t $out/share/fonts/truetype build/*.ttf"}
+  makeFlags = [ "INSTALLPATH=." ];
 
+  postInstall = ''
     install -Dm644 -t $out/etc/fonts/conf.d *.conf
-
     install -Dm644 -t $out/share/doc/${pname}-${version} OFL.txt FONTLOG.md
-
-    runHook postInstall
   '';
 
   meta = {
