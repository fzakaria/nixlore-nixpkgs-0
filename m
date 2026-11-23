From: "Trevor" <trevorm4swe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awakened-poe-trade: force use of electron_43
Date: Mon, 23 Nov 2026 00:27:16 +0000
Message-ID: <591917.patch.3f0ff0f83ecd@nixpkgs.nixlore.dev>
In-Reply-To: <591917@nixpkgs.nixlore.dev>
References: <591917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591917/commits/3f0ff0f83ecd6e0275c59285040b7f54ffd1a846
X-GitHub-Login: trevorm4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Electron 44 adds breaking changes for the clipboard API and the upstream
awakened-poe-trade uses the old sync versions of the APIs.
This causes the tool to silently fail when electron version is >= 44, so
forcing it to use electron 43 to prevent this from happening.
---
 pkgs/by-name/aw/awakened-poe-trade/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/awakened-poe-trade/package.nix b/pkgs/by-name/aw/awakened-poe-trade/package.nix
index 9525eb71dcfb..92eb3094bda4 100644
--- a/pkgs/by-name/aw/awakened-poe-trade/package.nix
+++ b/pkgs/by-name/aw/awakened-poe-trade/package.nix
@@ -4,7 +4,7 @@
   stdenv,
   appimageTools,
   makeWrapper,
-  electron,
+  electron_43,
   libxtst,
   libxt,
 
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postFixup = ''
-    makeWrapper ${lib.getExe electron} $out/bin/awakened-poe-trade \
+    makeWrapper ${lib.getExe electron_43} $out/bin/awakened-poe-trade \
       --add-flags $out/share/awakened-poe-trade/resources/app.asar \
       ${
         lib.optionalString (commandLineArgs != [ ]) "--add-flags ${lib.escapeShellArgs commandLineArgs}"
