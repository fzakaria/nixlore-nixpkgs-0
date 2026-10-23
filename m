From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] source-code-pro: modernize
Date: Fri, 23 Oct 2026 07:24:48 +0000
Message-ID: <577695.patch.b52f20f15f78@nixpkgs.nixlore.dev>
In-Reply-To: <577695@nixpkgs.nixlore.dev>
References: <577695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577695/commits/b52f20f15f78e397c1137fb5317e89865206a4c0
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/source-code-pro/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/so/source-code-pro/package.nix b/pkgs/by-name/so/source-code-pro/package.nix
index 9e505598ae4a..2d2802264bd7 100644
--- a/pkgs/by-name/so/source-code-pro/package.nix
+++ b/pkgs/by-name/so/source-code-pro/package.nix
@@ -5,12 +5,15 @@
   installFonts,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "source-code-pro";
   version = "2.042";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchzip {
-    url = "https://github.com/adobe-fonts/source-code-pro/releases/download/${version}R-u%2F1.062R-i%2F1.026R-vf/OTF-source-code-pro-${version}R-u_1.062R-i.zip";
+    url = "https://github.com/adobe-fonts/source-code-pro/releases/download/${finalAttrs.version}R-u%2F1.062R-i%2F1.026R-vf/OTF-source-code-pro-${finalAttrs.version}R-u_1.062R-i.zip";
     stripRoot = false;
     hash = "sha256-+BnfmD+AjObSoVxPvFAqbnMD2j5qf2YmbXGQtXoaiy0=";
   };
@@ -25,8 +28,8 @@ stdenvNoCC.mkDerivation rec {
       relrod
       coolcuber
     ];
-    platforms = with lib.platforms; all;
+    platforms = lib.platforms.all;
     homepage = "https://adobe-fonts.github.io/source-code-pro/";
     license = lib.licenses.ofl;
   };
-}
+})
