From: "Kirk Sweeney" <kirk@cntd.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fix: inline update script
Date: Wed, 31 Dec 2025 02:05:57 +0000
Message-ID: <475464.patch.890d0d41e769@nixpkgs.nixlore.dev>
In-Reply-To: <475464@nixpkgs.nixlore.dev>
References: <475464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475464/commits/890d0d41e769842ae4e90ae638f2e2f99317c641
X-GitHub-Login: kirksw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-pass-cli/package.nix | 7 ++++++-
 pkgs/by-name/pr/proton-pass-cli/update.sh   | 7 -------
 2 files changed, 6 insertions(+), 8 deletions(-)
 delete mode 100644 pkgs/by-name/pr/proton-pass-cli/update.sh

diff --git a/pkgs/by-name/pr/proton-pass-cli/package.nix b/pkgs/by-name/pr/proton-pass-cli/package.nix
index de443caf7148..53b920ed89ac 100644
--- a/pkgs/by-name/pr/proton-pass-cli/package.nix
+++ b/pkgs/by-name/pr/proton-pass-cli/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   makeWrapper,
+  writeShellScript,
   jq,
   curl,
   testers,
@@ -61,7 +62,11 @@ stdenv.mkDerivation (finalAttrs: {
       package = finalAttrs.finalPackage;
       command = "pass-cli --version";
     };
-    updateScript = ./update.sh;
+    updateScript = writeShellScript "update-version" ''
+      set -euo pipefail
+      ${lib.getExe curl} -fsSL -o pkgs/by-name/pr/proton-pass-cli/versions.json \
+        https://proton.me/download/pass-cli/versions.json
+    '';
   };
 
   meta = {
diff --git a/pkgs/by-name/pr/proton-pass-cli/update.sh b/pkgs/by-name/pr/proton-pass-cli/update.sh
deleted file mode 100644
index af298314abe6..000000000000
--- a/pkgs/by-name/pr/proton-pass-cli/update.sh
+++ /dev/null
@@ -1,7 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl
-# shellcheck shell=bash
-
-set -e
-
-curl https://proton.me/download/pass-cli/versions.json >versions.json
