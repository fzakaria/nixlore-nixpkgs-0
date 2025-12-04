From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.fetchtorrent: don't run these tests on Hydra, take 2
Date: Thu, 04 Dec 2025 14:52:28 +0000
Message-ID: <467841.patch.171b222cd7e3@nixpkgs.nixlore.dev>
In-Reply-To: <467841@nixpkgs.nixlore.dev>
References: <467841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467841/commits/171b222cd7e3e81e6b77910aff0547b9a24459d1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As reported in https://github.com/NixOS/nixpkgs/pull/464999#issuecomment-3593574707, I landed this on the wrong attrset and didn't check it.

Now validated with `nix-instantiate --strict  --json --eval -A tests.fetchtorrent.http-link.meta.hydraPlatforms`

(cherry picked from commit 2b6ffb3b326da00ecc04c78567fb698fe2d69bf6)
---
 pkgs/build-support/fetchtorrent/tests.nix | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/fetchtorrent/tests.nix b/pkgs/build-support/fetchtorrent/tests.nix
index 3e3f6c9adfb8..69d47d589998 100644
--- a/pkgs/build-support/fetchtorrent/tests.nix
+++ b/pkgs/build-support/fetchtorrent/tests.nix
@@ -29,11 +29,6 @@ let
     '';
     license = lib.licenses.cc-by-30;
     homepage = "https://durian.blender.org/";
-
-    # Reported in https://github.com/NixOS/nixpkgs/pull/458193#issuecomment-3575753211 that these
-    # tests are causing Hydra to spin for hours. They all pass locally, and we don't care too much
-    # about running them on Hydra.
-    hydraPlatforms = [ ];
   };
 
   # Via https://webtorrent.io/free-torrents
@@ -64,10 +59,20 @@ let
     popd
   '';
 
-  # Fixed output derivation hash is identical for all derivations: the empty
-  # directory.
   fetchtorrentWithHash =
-    args: fetchtorrent ({ hash = "sha256-pQpattmS9VmO3ZIQUFn66az8GSmB4IvYhTTCFn6SUmo="; } // args);
+    args:
+    fetchtorrent (
+      {
+        # Fixed output derivation hash is identical for all derivations: the empty directory.
+        hash = "sha256-pQpattmS9VmO3ZIQUFn66az8GSmB4IvYhTTCFn6SUmo=";
+
+        # Reported in https://github.com/NixOS/nixpkgs/pull/458193#issuecomment-3575753211
+        # that these tests are causing Hydra to spin for hours on macOS.
+        # They all pass locally, and we don't care too much about running them on Hydra.
+        meta.hydraPlatforms = [ ];
+      }
+      // args
+    );
 in
 # Seems almost but not quite worth using lib.mapCartesianProduct...
 builtins.mapAttrs (n: v: testers.invalidateFetcherByDrvHash fetchtorrentWithHash v) {
