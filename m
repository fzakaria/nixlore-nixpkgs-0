From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mpvScripts.modernx: use installFonts
Date: Mon, 02 Mar 2026 14:23:11 +0000
Message-ID: <495852.patch.fbd521e5e0ae@nixpkgs.nixlore.dev>
In-Reply-To: <495852@nixpkgs.nixlore.dev>
References: <495852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495852/commits/fbd521e5e0ae8b62990b6a4dcc8163a9ef5062c0
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/scripts/modernx.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/modernx.nix b/pkgs/by-name/mp/mpv/scripts/modernx.nix
index a5ae4e7b3c6f..886ba96a437f 100644
--- a/pkgs/by-name/mp/mpv/scripts/modernx.nix
+++ b/pkgs/by-name/mp/mpv/scripts/modernx.nix
@@ -2,6 +2,7 @@
   lib,
   buildLua,
   fetchFromGitHub,
+  installFonts,
   makeFontsConf,
   nix-update-script,
 }:
@@ -17,10 +18,8 @@ buildLua (finalAttrs: {
     hash = "sha256-q7DwyfmOIM7K1L7vvCpq1EM0RVpt9E/drhAa9rLYb1k=";
   };
 
-  postInstall = ''
-    mkdir -p $out/share/fonts
-    cp -r *.ttf $out/share/fonts
-  '';
+  nativeBuildInputs = [ installFonts ];
+
   passthru.extraWrapperArgs = [
     "--set"
     "FONTCONFIG_FILE"
