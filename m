From: "proitheus" <me@mail.proitheus.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] breaktimer: Use electron 41
Date: Thu, 02 Jul 2026 23:36:25 +0000
Message-ID: <537979.patch.741d9fe43a26@nixpkgs.nixlore.dev>
In-Reply-To: <537979@nixpkgs.nixlore.dev>
References: <537979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537979/commits/741d9fe43a26e7494b783634cddc9af69e6c8203
X-GitHub-Login: proItheus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the check of electron version matching upstream, since we are no longer matching it.

Signed-off-by: proitheus <me@mail.proitheus.top>
---
 pkgs/by-name/br/breaktimer/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/br/breaktimer/package.nix b/pkgs/by-name/br/breaktimer/package.nix
index 9fd129c237fc..361ce8d7e8be 100644
--- a/pkgs/by-name/br/breaktimer/package.nix
+++ b/pkgs/by-name/br/breaktimer/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   buildNpmPackage,
   copyDesktopItems,
-  electron_40,
+  electron_41,
   fetchFromGitHub,
   jq,
   makeDesktopItem,
@@ -13,7 +13,7 @@
 }:
 
 let
-  electron = electron_40;
+  electron = electron_41;
   nodejs = nodejs_24;
   description = "Cross-platform desktop app for managing periodic breaks";
 in
@@ -51,13 +51,6 @@ buildNpmPackage rec {
     copyDesktopItems
   ];
 
-  preBuild = ''
-    if [[ $(jq --raw-output '.devDependencies.electron' < package.json | grep -E --only-matching '\^[0-9]+' | sed -e 's/\^//') != ${lib.escapeShellArg (lib.versions.major electron.version)} ]]; then
-      echo 'ERROR: electron version mismatch'
-      exit 1
-    fi
-  '';
-
   buildPhase = ''
     runHook preBuild
 
