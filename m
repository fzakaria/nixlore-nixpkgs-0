From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] WIP fix out of tree usage
Date: Mon, 04 May 2026 21:31:49 +0000
Message-ID: <516645.patch.5c26b39ab25a@nixpkgs.nixlore.dev>
In-Reply-To: <516645@nixpkgs.nixlore.dev>
References: <516645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516645/commits/5c26b39ab25a20ff2fa2765fb06c97ab1aa3bae5
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs.tests.trivial-builders.references uses the out-of-tree
entrypoint. (Not perfect, but good enough, and a useful indicator,
it turns out)
---
 nixos/lib/testing/nodes.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
index 51399efec09f..6a90990b1829 100644
--- a/nixos/lib/testing/nodes.nix
+++ b/nixos/lib/testing/nodes.nix
@@ -53,13 +53,6 @@ let
               inherit (config) containers;
               nodes = config.nodesCompat;
             };
-            # FIXME: remove this and deprecate the old entrypoints
-            #        this is a workaround in order to observe and improve all internal tests
-            #        unfortunately the legacy entrypoints are used both internally
-            #        and out-of-tree, so leaving this in here risks breaking external users
-            #        Instead, we should rely on the identical all-tests.nix definition,
-            #        and use that consistently, so that we don't have to break users.
-            nix.enable = lib.mkDefault false;
           }
           (
             { options, ... }:
