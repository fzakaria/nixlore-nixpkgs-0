From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] nixosTests.zoom-us: drop unused arguments
Date: Thu, 10 Dec 2026 17:36:50 +0000
Message-ID: <600436.patch.f4341bf0faee@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/f4341bf0faee14d4dfb2cc89847c55410bd289e2
X-GitHub-Login: bfortz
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
