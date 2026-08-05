From: =?utf-8?q?Manuel_B=C3=A4renz?= <mbaerenz@heilmannsoftware.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] haskellPackages.essence-of-live-coding-warp: disable test suite
Date: Wed, 05 Aug 2026 08:46:25 +0000
Message-ID: <549454.patch.86b532d04cd8@nixpkgs.nixlore.dev>
In-Reply-To: <549454@nixpkgs.nixlore.dev>
References: <549454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549454/commits/86b532d04cd85eb4122d73dc873b12dc5eaaa274
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The warp test suite runs an HTTP server that needs the threaded RTS, but is
missing ghc-options: -threaded. Fixed upstream in
https://github.com/turion/essence-of-live-coding/pull/153.

Assisted-by: Claude Code (Claude Opus 4.8)
---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 959acc59f0d8..933ddc04a28a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2968,6 +2968,11 @@ with haskellLib;
   # once a release/Hackage revision with the relaxed bound reaches nixpkgs.
   rhine = dontCheck super.rhine;
 
+  # The warp test suite runs an HTTP server that needs the threaded RTS, but the
+  # test suite is missing `ghc-options: -threaded`. Fixed upstream in
+  # https://github.com/turion/essence-of-live-coding/pull/153; drop once released.
+  essence-of-live-coding-warp = dontCheck super.essence-of-live-coding-warp;
+
   # 2025-04-13: jailbreak to allow th-abstraction >= 0.7
   crucible = doJailbreak super.crucible;
 
