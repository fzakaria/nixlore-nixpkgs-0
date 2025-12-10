From: "James Hollowell" <jamesthollowell@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] nixos/tests/ersatz: migrate to runTest
Date: Wed, 10 Dec 2025 00:54:51 +0000
Message-ID: <469452.patch.31af71f4edda@nixpkgs.nixlore.dev>
In-Reply-To: <469452@nixpkgs.nixlore.dev>
References: <469452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469452/commits/31af71f4edda735718f21528b201cecedc24a2d2
X-GitHub-Login: lafoush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ca4316aadf41fa9fbe0238fff59fa78972a47a95)
---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/ersatztv.nix  | 34 ++++++++++++++++------------------
 2 files changed, 17 insertions(+), 19 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 54ec440fdc4f..db6294b49a34 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -522,7 +522,7 @@ in
   };
   ergo = runTest ./ergo.nix;
   ergochat = runTest ./ergochat.nix;
-  ersatztv = handleTest ./ersatztv.nix { };
+  ersatztv = runTest ./ersatztv.nix;
   espanso = import ./espanso.nix {
     inherit (pkgs) lib;
     inherit runTest;
diff --git a/nixos/tests/ersatztv.nix b/nixos/tests/ersatztv.nix
index 0924579a74d9..9bc179dfc697 100644
--- a/nixos/tests/ersatztv.nix
+++ b/nixos/tests/ersatztv.nix
@@ -1,21 +1,19 @@
-import ./make-test-python.nix (
-  { lib, ... }:
+{ lib, ... }:
 
-  {
-    name = "ersatztv";
-    meta.maintainers = with lib.maintainers; [ allout58 ];
+{
+  name = "ersatztv";
+  meta.maintainers = with lib.maintainers; [ allout58 ];
 
-    nodes.machine =
-      { ... }:
-      {
-        services.ersatztv.enable = true;
-      };
+  nodes.machine =
+    { ... }:
+    {
+      services.ersatztv.enable = true;
+    };
 
-    # ErsatzTV doesn't really have an API to speak of currently, so just check if it responds at all
-    testScript = ''
-      machine.wait_for_unit("ersatztv.service")
-      machine.wait_for_open_port(8409)
-      machine.succeed("curl --fail http://localhost:8409/")
-    '';
-  }
-)
+  # ErsatzTV doesn't really have an API to speak of currently, so just check if it responds at all
+  testScript = ''
+    machine.wait_for_unit("ersatztv.service")
+    machine.wait_for_open_port(8409)
+    machine.succeed("curl --fail http://localhost:8409/")
+  '';
+}
