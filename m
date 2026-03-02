From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mpvScripts.modernz: use installFonts
Date: Mon, 02 Mar 2026 14:23:12 +0000
Message-ID: <495852.patch.5fa0ff192acb@nixpkgs.nixlore.dev>
In-Reply-To: <495852@nixpkgs.nixlore.dev>
References: <495852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495852/commits/5fa0ff192acb6768a4b39d825465bbd515865b48
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/scripts/modernz.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/modernz.nix b/pkgs/by-name/mp/mpv/scripts/modernz.nix
index 17b0700286fd..ac8ac744fa0a 100644
--- a/pkgs/by-name/mp/mpv/scripts/modernz.nix
+++ b/pkgs/by-name/mp/mpv/scripts/modernz.nix
@@ -2,6 +2,7 @@
   lib,
   buildLua,
   fetchFromGitHub,
+  installFonts,
   makeFontsConf,
   nix-update-script,
 }:
@@ -17,9 +18,7 @@ buildLua (finalAttrs: {
     hash = "sha256-9jth8TCAx/cmbAfO8s+1WPpMDuF79gQtVlC4OG2adrA=";
   };
 
-  postInstall = ''
-    install -Dt $out/share/fonts *.ttf
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   passthru.extraWrapperArgs = [
     "--set"
