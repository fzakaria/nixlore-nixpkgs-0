From: "James Hollowell" <jamesthollowell@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/ersatz: migrate to runTest
Date: Tue, 25 Nov 2025 03:55:08 +0000
Message-ID: <464794.patch.ca4316aadf41@nixpkgs.nixlore.dev>
In-Reply-To: <464794@nixpkgs.nixlore.dev>
References: <464794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464794/commits/ca4316aadf41fa9fbe0238fff59fa78972a47a95
X-GitHub-Login: allout58
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/ersatztv.nix  | 34 ++++++++++++++++------------------
 2 files changed, 17 insertions(+), 19 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9902d3e7e686..e54cceea4f2d 100644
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
