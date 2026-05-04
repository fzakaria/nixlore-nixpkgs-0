From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] !fixup WIP
Date: Mon, 04 May 2026 21:31:47 +0000
Message-ID: <516645.patch.9776c1b3955a@nixpkgs.nixlore.dev>
In-Reply-To: <516645@nixpkgs.nixlore.dev>
References: <516645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516645/commits/9776c1b3955a907e7d7e4ae6029868a19135adb7
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/nodes.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
index 98d3bfdab3e3..51399efec09f 100644
--- a/nixos/lib/testing/nodes.nix
+++ b/nixos/lib/testing/nodes.nix
@@ -53,7 +53,13 @@ let
               inherit (config) containers;
               nodes = config.nodesCompat;
             };
-        nix.enable = lib.mkDefault false;
+            # FIXME: remove this and deprecate the old entrypoints
+            #        this is a workaround in order to observe and improve all internal tests
+            #        unfortunately the legacy entrypoints are used both internally
+            #        and out-of-tree, so leaving this in here risks breaking external users
+            #        Instead, we should rely on the identical all-tests.nix definition,
+            #        and use that consistently, so that we don't have to break users.
+            nix.enable = lib.mkDefault false;
           }
           (
             { options, ... }:
