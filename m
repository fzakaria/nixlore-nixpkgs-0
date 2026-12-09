From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] nixosTests.zoom-us: drop unused arguments
Date: Wed, 09 Dec 2026 16:47:21 +0000
Message-ID: <599919.patch.6d76eeaba9a1@nixpkgs.nixlore.dev>
In-Reply-To: <599919@nixpkgs.nixlore.dev>
References: <599919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599919/commits/6d76eeaba9a1de7e5e4bdee0daf03235d9111c91
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/zoom-us.nix | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/nixos/tests/zoom-us.nix b/nixos/tests/zoom-us.nix
index 76a64d7f311d..2627261b80ae 100644
--- a/nixos/tests/zoom-us.nix
+++ b/nixos/tests/zoom-us.nix
@@ -1,19 +1,12 @@
-{
-  hostPkgs,
-  lib,
-  pkgs,
-  ...
-}:
+{ pkgs, ... }:
 {
   name = "zoom-us";
   meta = { inherit (pkgs.zoom-us.meta) maintainers; };
 
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      imports = [ ./common/x11.nix ];
-      programs.zoom-us.enable = true;
-    };
+  nodes.machine = {
+    imports = [ ./common/x11.nix ];
+    programs.zoom-us.enable = true;
+  };
 
   testScript = ''
     import time
