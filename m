From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "signal-desktop: deprecate commandLineArgs override"
Date: Sat, 18 Apr 2026 22:45:26 +0000
Message-ID: <511254.patch.7a20f9a4d9c4@nixpkgs.nixlore.dev>
In-Reply-To: <511254@nixpkgs.nixlore.dev>
References: <511254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511254/commits/7a20f9a4d9c464c1c7b9ce88e38c7ba2e4fa4810
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ec327517403436f4159d0cf2e901a012f75b8579.

See https://github.com/NixOS/nixpkgs/pull/510420#pullrequestreview-4116947575

Not-cherry-picked-because: Reverting on stable only (at least at this time)
---
 pkgs/by-name/si/signal-desktop/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index f317b3e9eb24..7e474312258d 100644
--- a/pkgs/by-name/si/signal-desktop/package.nix
+++ b/pkgs/by-name/si/signal-desktop/package.nix
@@ -23,9 +23,6 @@
 
   withAppleEmojis ? false,
 }:
-assert lib.warnIf (commandLineArgs != "")
-  "`commandLineArgs` has been deprecated and will be removed in the future. Consider creating a wrapper script or a desktop entry with your desired flags."
-  true;
 let
   nodejs = nodejs_24;
   pnpm = pnpm_10;
