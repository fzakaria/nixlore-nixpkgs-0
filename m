From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] DO NOT MERGE
Date: Mon, 04 May 2026 21:31:36 +0000
Message-ID: <516645.patch.01343dac2397@nixpkgs.nixlore.dev>
In-Reply-To: <516645@nixpkgs.nixlore.dev>
References: <516645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516645/commits/01343dac23972624788b0c46f3e2d1d5592b1550
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This disables nix for all tests including out-of-tree ones.
This is *NOT ACCEPTABLE*.

Goal:
find out which of the few tests invoked through `handleTest*`
need `nix.enable = true;`.

These two commits were parented by
commit c3590535fb85011b75ca0fab81ada53191a09787
Hydra job https://hydra.nixos.org/eval/1825029#tabs-inputs
---
 nixos/lib/testing/nodes.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
index dfd7a7278277..e9ad57b0514b 100644
--- a/nixos/lib/testing/nodes.nix
+++ b/nixos/lib/testing/nodes.nix
@@ -50,6 +50,7 @@ let
           inherit (config) containers;
           nodes = config.nodesCompat;
         };
+        nix.enable = lib.mkDefault false;
       }
       (
         { options, ... }:
