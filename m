From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vmTools.extractFs, extractMTDfs: copy dotfiles and stop ignoring errors
Date: Wed, 07 Oct 2026 21:37:08 +0000
Message-ID: <571511.patch.f3fb340b345b@nixpkgs.nixlore.dev>
In-Reply-To: <571511@nixpkgs.nixlore.dev>
References: <571511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571511/commits/f3fb340b345b449f5ab5e5522dd9d535c9c072f6
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cp tmp/* $out/` skipped files whose names start with a dot, and
extractFs also ignored any error from the copy.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/build-support/vm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index a55f7905f88d..974902f4c135 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -446,7 +446,7 @@ let
           mkdir -p tmp
           mount -o loop,ro,ufstype=44bsd ${lib.optionalString (fs != null) "-t ${fs} "}${file} tmp ||
             mount -o loop,ro ${lib.optionalString (fs != null) "-t ${fs} "}${file} tmp
-          cp -Rv tmp/* $out/ || exit 0
+          cp -Rv tmp/. $out/
         '';
       }
     );
@@ -476,7 +476,7 @@ let
           dd if=${file} of=/dev/mtd0
           mount ${lib.optionalString (fs != null) "-t ${fs} "}/dev/mtdblock0 tmp
 
-          cp -R tmp/* $out/
+          cp -R tmp/. $out/
         '';
       }
     );
