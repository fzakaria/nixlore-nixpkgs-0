From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.fetchtorrent: avoid builtins.convertHash
Date: Wed, 12 Nov 2025 17:57:54 +0000
Message-ID: <460994.patch.081f2178924e@nixpkgs.nixlore.dev>
In-Reply-To: <460994@nixpkgs.nixlore.dev>
References: <460994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460994/commits/081f2178924ea1b32583d0f89eb657490218754b
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This function wasn't added until Nix 2.19, so we shouldn't (yet) be
relying on it.
---
 pkgs/build-support/fetchtorrent/tests.nix | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/build-support/fetchtorrent/tests.nix b/pkgs/build-support/fetchtorrent/tests.nix
index c0ef386e2098..57ad7941c8a3 100644
--- a/pkgs/build-support/fetchtorrent/tests.nix
+++ b/pkgs/build-support/fetchtorrent/tests.nix
@@ -62,17 +62,7 @@ let
   # Fixed output derivation hash is identical for all derivations: the empty
   # directory.
   fetchtorrentWithHash =
-    args:
-    fetchtorrent (
-      {
-        hash = builtins.convertHash {
-          hash = emptyDirectory.outputHash;
-          toHashFormat = "sri";
-          hashAlgo = emptyDirectory.outputHashAlgo;
-        };
-      }
-      // args
-    );
+    args: fetchtorrent ({ hash = "sha256-pQpattmS9VmO3ZIQUFn66az8GSmB4IvYhTTCFn6SUmo="; } // args);
 in
 # Seems almost but not quite worth using lib.mapCartesianProduct...
 builtins.mapAttrs (n: v: testers.invalidateFetcherByDrvHash fetchtorrentWithHash v) {
