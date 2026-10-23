From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shogihome: improve version source
Date: Fri, 23 Oct 2026 00:32:10 +0000
Message-ID: <577582.patch.a4aada858642@nixpkgs.nixlore.dev>
In-Reply-To: <577582@nixpkgs.nixlore.dev>
References: <577582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577582/commits/a4aada8586423b9eb61f6fe58d37e4071268b908
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4108af514d367b103eec02d2aacc9b841e4d6ccc)
---
 pkgs/by-name/sh/shogihome/package.nix | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shogihome/package.nix b/pkgs/by-name/sh/shogihome/package.nix
index 881f2071edbb..a8bd8d142525 100644
--- a/pkgs/by-name/sh/shogihome/package.nix
+++ b/pkgs/by-name/sh/shogihome/package.nix
@@ -13,6 +13,8 @@
   _experimental-update-script-combinators,
   writeShellApplication,
   nix,
+  curl,
+  common-updater-scripts,
   jq,
   gnugrep,
 }:
@@ -130,9 +132,26 @@ buildNpmPackage (finalAttrs: {
 
   passthru = {
     updateScript = _experimental-update-script-combinators.sequence [
+      (lib.getExe (writeShellApplication {
+        name = "${finalAttrs.pname}-version-updater";
+
+        runtimeInputs = [
+          curl
+          jq
+          common-updater-scripts
+        ];
+
+        # Use release.json as the primary source rather than git tags or GitHub releases:
+        # https://github.com/sunfish-shogi/shogihome/issues/1704#issuecomment-5105936699
+        text = ''
+          version="$(curl -s 'https://sunfish-shogi.github.io/shogihome/release.json' | jq -r '.latest.version')"
+          update-source-version '${finalAttrs.pname}' "$version"
+        '';
+      }))
+      # Update src.hash and npmDepsHash
       (nix-update-script {
         extraArgs = [
-          "--version-regex=^v([\\d\\.]+)$"
+          "--version=skip"
         ];
       })
       (lib.getExe (writeShellApplication {
