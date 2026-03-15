From: "arch-fan" <juanserracines@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pear-desktop: command line args build by list
Date: Sun, 15 Mar 2026 17:35:34 +0000
Message-ID: <500157.patch.23fd78a26cf7@nixpkgs.nixlore.dev>
In-Reply-To: <500157@nixpkgs.nixlore.dev>
References: <500157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500157/commits/23fd78a26cf726f0a057efe88b30d4d3af579f29
X-GitHub-Login: arch-fan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pear-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pe/pear-desktop/package.nix b/pkgs/by-name/pe/pear-desktop/package.nix
index b88d5bc46d6a..47a11ce719bc 100644
--- a/pkgs/by-name/pe/pear-desktop/package.nix
+++ b/pkgs/by-name/pe/pear-desktop/package.nix
@@ -14,7 +14,7 @@
   nix-update-script,
 
   # Extra Chromium/Electron flags for eg driver-specific GPU tuning
-  commandLineArgs ? "",
+  commandLineArgs ? [ ],
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "pear-desktop";
@@ -102,8 +102,8 @@ stdenv.mkDerivation (finalAttrs: {
     ''
       makeWrapper ${electron}/bin/electron $out/bin/pear-desktop \
     ''
-    + lib.optionalString (commandLineArgs != "") ''
-      --add-flags ${lib.escapeShellArg commandLineArgs} \
+    + lib.optionalString (commandLineArgs != [ ]) ''
+      --add-flags ${lib.escapeShellArg (lib.concatStringsSep " " commandLineArgs)} \
     ''
     + ''
       --add-flags $out/share/pear-desktop/resources/app.asar \
