From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release: remove tests.allDrivers
Date: Tue, 16 Jun 2026 18:09:26 +0000
Message-ID: <532396.patch.04f917691576@nixpkgs.nixlore.dev>
In-Reply-To: <532396@nixpkgs.nixlore.dev>
References: <532396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532396/commits/04f917691576210165bc7625375b7ffff417c26e
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We discussed in #staging:nixos.org (Matrix) that the drivers itself are
helpful for development, but that executing them in Hydra don't provide
a benefit over executing the tests themself.
---
 nixos/release.nix | 21 ---------------------
 1 file changed, 21 deletions(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index efc2570c5a70..baecebb63580 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -54,27 +54,6 @@ let
               ${system} = hydraJob test;
             }
         );
-    }
-    // {
-      # for typechecking of the scripts and evaluation of
-      # the nodes, without running VMs.
-      allDrivers = import ./tests/all-tests.nix {
-        inherit system;
-        pkgs = import ./.. { inherit system; };
-        callTest =
-          config:
-          let
-            inherit (config) driver;
-          in
-          lib.optionalAttrs (builtins.elem system (getPlatforms driver)) (
-            if attrNamesOnly then
-              hydraJob driver
-            else
-              {
-                ${system} = hydraJob driver;
-              }
-          );
-      };
     };
 
   allTests = foldAttrs recursiveUpdate { } (
