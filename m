From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shogihome: unpin electron version
Date: Fri, 23 Oct 2026 00:46:40 +0000
Message-ID: <577589.patch.8595018be641@nixpkgs.nixlore.dev>
In-Reply-To: <577589@nixpkgs.nixlore.dev>
References: <577589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577589/commits/8595018be6415cbe12be62e3acd124cedec14a41
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Electron 43 is already used in upstream's development branch without any workarounds:
https://github.com/sunfish-shogi/shogihome/commit/453b40e967dddbdc99910d5e17cc4fbd961bff2e#diff-7ae45ad102eab3b6d7e7896acd08c427a9b25b346470d7bc6507b6481575d519R95

(cherry picked from commit bf0793d5a1b88f23f10a37158d328ebc8cde6c21)
---
 pkgs/by-name/sh/shogihome/package.nix | 25 ++-----------------------
 1 file changed, 2 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/sh/shogihome/package.nix b/pkgs/by-name/sh/shogihome/package.nix
index a8bd8d142525..b1a1197d47c3 100644
--- a/pkgs/by-name/sh/shogihome/package.nix
+++ b/pkgs/by-name/sh/shogihome/package.nix
@@ -4,7 +4,8 @@
   buildNpmPackage,
   fetchFromGitHub,
   makeWrapper,
-  electron_42,
+  # Both upstream stable and latest releases often stay on EOL Electron.
+  electron,
   cacert,
   makeDesktopItem,
   copyDesktopItems,
@@ -12,16 +13,11 @@
   nix-update-script,
   _experimental-update-script-combinators,
   writeShellApplication,
-  nix,
   curl,
   common-updater-scripts,
   jq,
-  gnugrep,
 }:
 
-let
-  electron = electron_42;
-in
 buildNpmPackage (finalAttrs: {
   pname = "shogihome";
   version = "1.29.1";
@@ -154,23 +150,6 @@ buildNpmPackage (finalAttrs: {
           "--version=skip"
         ];
       })
-      (lib.getExe (writeShellApplication {
-        name = "${finalAttrs.pname}-electron-updater";
-        runtimeInputs = [
-          nix
-          jq
-          gnugrep
-        ];
-        runtimeEnv = {
-          PNAME = finalAttrs.pname;
-          PKG_FILE = toString ./package.nix;
-        };
-        text = ''
-          new_src="$(nix-build --attr "pkgs.$PNAME.src" --no-out-link)"
-          new_electron_major="$(jq '.devDependencies.electron' "$new_src/package.json" | grep --perl-regexp --only-matching '\d+' | head -n 1)"
-          sed -i -E "s/electron_[0-9]+/electron_$new_electron_major/g" "$PKG_FILE"
-        '';
-      }))
     ];
   };
 
