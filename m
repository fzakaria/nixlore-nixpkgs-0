From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vmTools.extractMTDfs: drop modules that no longer exist
Date: Wed, 07 Oct 2026 21:37:07 +0000
Message-ID: <571511.patch.06a8fb06846c@nixpkgs.nixlore.dev>
In-Reply-To: <571511@nixpkgs.nixlore.dev>
References: <571511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571511/commits/06a8fb06846cec5945d01e75a334fbc31844c1d7
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mtdchar has been part of mtd.ko for a long time, and there is no zlib
module. modprobe failed on both, so extractMTDfs always failed.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/build-support/vm/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index fdd10e2b5b7b..a55f7905f88d 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -467,10 +467,8 @@ let
           ln -s ${kernelModules}/lib /lib
           ${kmod}/bin/modprobe mtd
           ${kmod}/bin/modprobe mtdram total_size=131072
-          ${kmod}/bin/modprobe mtdchar
           ${kmod}/bin/modprobe mtdblock
           ${kmod}/bin/modprobe jffs2
-          ${kmod}/bin/modprobe zlib
 
           mkdir -p $out
           mkdir -p tmp
