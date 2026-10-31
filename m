From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joaosreis@outlook.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] craft-fonts: 0-unstable-2026-10-11 -> 0-unstable-2026-10-25
Date: Sat, 31 Oct 2026 23:02:29 +0000
Message-ID: <581571.patch.9c91518d7eb9@nixpkgs.nixlore.dev>
In-Reply-To: <581571@nixpkgs.nixlore.dev>
References: <581571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581571/commits/9c91518d7eb9b133fc4cd8a19b016d5e8a4f3605
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/craft-fonts/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/craft-fonts/package.nix b/pkgs/by-name/cr/craft-fonts/package.nix
index 52a257874748..f6e17b329280 100644
--- a/pkgs/by-name/cr/craft-fonts/package.nix
+++ b/pkgs/by-name/cr/craft-fonts/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "craft-fonts";
-  version = "0-unstable-2026-10-11";
+  version = "0-unstable-2026-10-25";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -15,8 +15,8 @@ stdenvNoCC.mkDerivation {
   src = fetchFromGitHub {
     owner = "storytold";
     repo = "craft-fonts";
-    rev = "3d9ab3a132ed0eff457e424226a435a901da30d3";
-    hash = "sha256-mNnDzBcOp1X10dzmiW0iBAkb74QjuzMO4slWudxXCTE=";
+    rev = "aced4137c022f1f587624d48e81ec77e1914a9cc";
+    hash = "sha256-5GjvL6EMCtOzK1/XbbzuBJDYpHC4SfBbOpGbPRjeME8=";
   };
 
   nativeBuildInputs = [ installFonts ];
@@ -27,6 +27,8 @@ stdenvNoCC.mkDerivation {
   postInstall = ''
     install -d $out/fonts
     install -m644 fonts/manifest.txt $out/fonts/
+    install -m644 fonts/simplified-chinese-manifest.txt $out/fonts/
+    install -m644 fonts/latin-manifest.txt $out/fonts/
 
     for dir in fonts/*/; do
       family=$(basename "$dir")
