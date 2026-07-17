From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] haskellPackages.no-recursion: warn for obsolete override
Date: Fri, 17 Jul 2026 20:40:40 +0000
Message-ID: <543047.patch.b72ec6bdee93@nixpkgs.nixlore.dev>
In-Reply-To: <543047@nixpkgs.nixlore.dev>
References: <543047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543047/commits/b72ec6bdee93b788add53e382449f5ab48f476a8
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A fix has been merged upstream, but not released, yet - so adding the
warning to pick that up automatically on the next bump.
---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 48d2977a71c4..e51c616b5cf4 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1612,7 +1612,7 @@ with haskellLib;
 
   # 2026-07-02: allow doctest 0.25
   # https://github.com/sellout/no-recursion/issues/46
-  no-recursion = doJailbreak super.no-recursion;
+  no-recursion = warnAfterVersion "0.4.0.0" (doJailbreak super.no-recursion);
 
   # https://github.com/ghcjs/jsaddle/pull/165
   jsaddle-warp = appendPatch (fetchpatch {
