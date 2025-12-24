From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yubioath-flutter: remove not useful screenshot makeWrapper args
Date: Wed, 24 Dec 2025 12:16:16 +0000
Message-ID: <473840.patch.ea6b0160633a@nixpkgs.nixlore.dev>
In-Reply-To: <473840@nixpkgs.nixlore.dev>
References: <473840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473840/commits/ea6b0160633a58320d5895761795a97d9e1eceb7
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This probably has stopped working since:
https://gitlab.gnome.org/GNOME/gnome-shell/-/merge_requests/3760
---
 pkgs/by-name/yu/yubioath-flutter/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/yu/yubioath-flutter/package.nix b/pkgs/by-name/yu/yubioath-flutter/package.nix
index 000840a1551f..dcc49c926388 100644
--- a/pkgs/by-name/yu/yubioath-flutter/package.nix
+++ b/pkgs/by-name/yu/yubioath-flutter/package.nix
@@ -73,14 +73,6 @@ flutter347.buildFlutterApplication (finalAttrs: {
       --replace-fail "@EXEC_PATH/linux_support/com.yubico.yubioath.png" "com.yubico.yubioath"
   '';
 
-  # Needed for QR scanning to work
-  extraWrapProgramArgs = [
-    "--prefix"
-    "PATH"
-    ":"
-    (lib.makeBinPath [ gnome-screenshot ])
-  ];
-
   passthru = {
     helper = python3Packages.callPackage ./helper.nix { inherit (finalAttrs) src version meta; };
     pubspecSource =
