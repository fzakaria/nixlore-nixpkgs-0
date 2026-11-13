From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openasar: fix videos and GIFs not playing
Date: Fri, 13 Nov 2026 12:23:32 +0000
Message-ID: <587646.patch.eeb8fd0c0f25@nixpkgs.nixlore.dev>
In-Reply-To: <587646@nixpkgs.nixlore.dev>
References: <587646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587646/commits/eeb8fd0c0f25393e179b6ce1006b242325705179
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: 4evy <git@evy.pink>
---
 pkgs/by-name/op/openasar/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/op/openasar/package.nix b/pkgs/by-name/op/openasar/package.nix
index 8ea0346e071c..1bf470bb9b29 100644
--- a/pkgs/by-name/op/openasar/package.nix
+++ b/pkgs/by-name/op/openasar/package.nix
@@ -31,6 +31,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     # Hardcode unzip path
     substituteInPlace ./src/updater/moduleUpdater.js \
       --replace \'unzip\' \'${unzip}/bin/unzip\'
+
+    # Fix for videos and GIFs not playing
+    substituteInPlace src/cmdSwitches.js \
+      --replace-fail 'libopenh264-2.5.1-linux64.7.so' 'libopenh264-2.7.0-linux64.8.so' \
+      --replace-fail 'EnableDrDc,' ""
+
     # Remove auto-update feature
     echo "module.exports = async () => log('AsarUpdate', 'Removed');" > ./src/asarUpdate.js
   '';
