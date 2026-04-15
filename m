From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "signal-desktop: deprecate commandLineArgs override"
Date: Wed, 15 Apr 2026 21:18:19 +0000
Message-ID: <510420.patch.e29239505be6@nixpkgs.nixlore.dev>
In-Reply-To: <510420@nixpkgs.nixlore.dev>
References: <510420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510420/commits/e29239505be652028efce5a4cf1bfd8918c53ee8
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 60304c712e2f68a3331cd7af142035262effa218.
---
 pkgs/by-name/si/signal-desktop/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index 48454e6de50a..4a7f699d69d6 100644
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
   pnpm = pnpm_10_29_2;
