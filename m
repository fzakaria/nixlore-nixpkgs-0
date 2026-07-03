From: "ad030" <68517956+ad030@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zennotes-desktop: 2.8.0 -> 2.10.0
Date: Fri, 03 Jul 2026 12:08:59 +0000
Message-ID: <538106.patch.5dd08dc6340a@nixpkgs.nixlore.dev>
In-Reply-To: <538106@nixpkgs.nixlore.dev>
References: <538106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538106/commits/5dd08dc6340a096f0f70d1638b1c6ea0c736740b
X-GitHub-Login: ad030
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zennotes-desktop/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ze/zennotes-desktop/package.nix b/pkgs/by-name/ze/zennotes-desktop/package.nix
index 4264cd2d426c..0ff41ba76151 100644
--- a/pkgs/by-name/ze/zennotes-desktop/package.nix
+++ b/pkgs/by-name/ze/zennotes-desktop/package.nix
@@ -13,14 +13,14 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "zennotes-desktop";
-  version = "2.8.0";
-  npmDepsHash = "sha256-4YEBo/8HIMcvlj36ACv5r9iN995/QX2mc6vwTZh4AV8=";
+  version = "2.10.0";
+  npmDepsHash = "sha256-YjY62Gko3lrxVe4ZPe/zcSaNOwhqql8M+33IdpY+//M=";
 
   src = fetchFromGitHub {
     owner = "ZenNotes";
     repo = "zennotes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cVFiL1SNMmLZQyce83hNbE7NLuTPIQqNhDaeiUkK+mo=";
+    hash = "sha256-xkrFZK5go56BibSuyhtD2A/rURzOgtCa2X5KxoVLG0A=";
   };
 
   npmWorkspace = "apps/desktop";
@@ -51,7 +51,7 @@ buildNpmPackage (finalAttrs: {
       --add-flags "$out/lib/node_modules/zennotes-monorepo/apps/desktop"
 
     ${lib.optionalString installCli ''
-      makeWrapper ${electron_41}/libexec/electron/electron $out/bin/zen \
+      makeWrapper ${electron_41}/libexec/electron/electron $out/bin/zn \
         --set ELECTRON_RUN_AS_NODE 1 \
         --add-flags "$out/lib/node_modules/zennotes-monorepo/apps/desktop/out/main/cli.js"
     ''}
@@ -89,6 +89,7 @@ buildNpmPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       justkrysteq
       Br1ght0ne
+      ad030
     ];
     mainProgram = "zennotes-desktop";
     platforms = lib.platforms.darwin ++ lib.platforms.linux;
