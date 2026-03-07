From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] fetchtorrent: disable tests that now warn about future deprecation
Date: Sat, 07 Mar 2026 00:11:01 +0000
Message-ID: <497402.patch.b20865b73214@nixpkgs.nixlore.dev>
In-Reply-To: <497402@nixpkgs.nixlore.dev>
References: <497402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497402/commits/b20865b73214f86db1fbec25ed7ccb4835f69183
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchtorrent/tests.nix | 56 ++++++++++++++---------
 1 file changed, 34 insertions(+), 22 deletions(-)

diff --git a/pkgs/build-support/fetchtorrent/tests.nix b/pkgs/build-support/fetchtorrent/tests.nix
index 69d47d589998..bfefdb942ddf 100644
--- a/pkgs/build-support/fetchtorrent/tests.nix
+++ b/pkgs/build-support/fetchtorrent/tests.nix
@@ -94,16 +94,22 @@ builtins.mapAttrs (n: v: testers.invalidateFetcherByDrvHash fetchtorrentWithHash
     backend = "transmission";
     inherit (flattened) postFetch;
   };
-  http-link-rqbit = {
-    inherit (http) url;
-    backend = "rqbit";
-    inherit (flattened) postFetch;
-  };
-  magnet-link-rqbit = {
-    inherit (magnet) url;
-    backend = "rqbit";
-    inherit (flattened) postFetch;
-  };
+  #
+  # Disabled because these warn that flatten hasn't been explicitly
+  # set to true, and warnings are treated as failures in tests.
+  #
+  # Re-enable these tests when flatten defaults to true.
+  #
+  #http-link-rqbit = {
+  #  inherit (http) url;
+  #  backend = "rqbit";
+  #  inherit (flattened) postFetch;
+  #};
+  #magnet-link-rqbit = {
+  #  inherit (magnet) url;
+  #  backend = "rqbit";
+  #  inherit (flattened) postFetch;
+  #};
   http-link-rqbit-flattened = {
     inherit (http) url;
     backend = "rqbit";
@@ -116,16 +122,22 @@ builtins.mapAttrs (n: v: testers.invalidateFetcherByDrvHash fetchtorrentWithHash
     flatten = true;
     inherit (flattened) postFetch;
   };
-  http-link-rqbit-unflattened = {
-    inherit (http) url;
-    backend = "rqbit";
-    flatten = false;
-    inherit (unflattened) postFetch;
-  };
-  magnet-link-rqbit-unflattened = {
-    inherit (magnet) url;
-    backend = "rqbit";
-    flatten = false;
-    inherit (unflattened) postFetch;
-  };
+  #
+  # Disabled because these warn that `flatten = false` is deprecated
+  # and will be removed.
+  #
+  # Remove these when support for `flatten = false` is completely removed.
+  #
+  #http-link-rqbit-unflattened = {
+  #  inherit (http) url;
+  #  backend = "rqbit";
+  #  flatten = false;
+  #  inherit (unflattened) postFetch;
+  #};
+  #magnet-link-rqbit-unflattened = {
+  #  inherit (magnet) url;
+  #  backend = "rqbit";
+  #  flatten = false;
+  #  inherit (unflattened) postFetch;
+  #};
 }
