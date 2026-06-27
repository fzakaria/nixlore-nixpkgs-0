From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] freescout: fix passthru tests
Date: Sat, 27 Jun 2026 14:22:12 +0000
Message-ID: <536055.patch.33bd477c5dde@nixpkgs.nixlore.dev>
In-Reply-To: <536055@nixpkgs.nixlore.dev>
References: <536055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536055/commits/33bd477c5dde1e6cb0741cbd1c86be54a199f4fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This must be a flat attribute set, not a nested one.
---
 pkgs/by-name/fr/freescout/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/freescout/package.nix b/pkgs/by-name/fr/freescout/package.nix
index 440fad6b2a9a..3e025467f52c 100644
--- a/pkgs/by-name/fr/freescout/package.nix
+++ b/pkgs/by-name/fr/freescout/package.nix
@@ -46,9 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.tests = {
-    inherit (nixosTests) freescout;
-  };
+  passthru.tests = lib.attrValues nixosTests.freescout;
 
   # Because freescout is searching for some folders only relative to it's own source location, we need to have the symlinks to the actual locations in here
   dontCheckForBrokenSymlinks = true;
