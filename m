From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.simple: drop minimal profile
Date: Mon, 15 Sep 2025 15:32:14 +0000
Message-ID: <443191.patch.8058ffe71cc0@nixpkgs.nixlore.dev>
In-Reply-To: <443191@nixpkgs.nixlore.dev>
References: <443191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443191/commits/8058ffe71cc00cf7cdf100b71dd99f1194ec29e2
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be a test that will change whenever most likely *all* NixOS
tests change. As such it should use the most "default" configuration
possible. This decreases chances of a change that will affect almost
other NixOS tests to go unnoticed by this test.

With the minimal profile used previously, there could be changes made to
the default behavior of NixOS modules which were explicitly disabled in
this profile. These would not change the simple test, but would change
all other tests.

Removing as many moving parts as possible from this test should make it
the most default it can be. It now contains only pieces that every other
NixOS test has, too: A name, a machine and a testScript. But nothing
fancy.

(cherry picked from commit 6d90bae447d390a76c997407783cc9b249236df6)
---
 nixos/tests/simple.nix | 28 +++++++++-------------------
 1 file changed, 9 insertions(+), 19 deletions(-)

diff --git a/nixos/tests/simple.nix b/nixos/tests/simple.nix
index ab9cf1d9768f..0c2eeb8dbf66 100644
--- a/nixos/tests/simple.nix
+++ b/nixos/tests/simple.nix
@@ -1,21 +1,11 @@
-import ./make-test-python.nix (
-  { pkgs, ... }:
-  {
-    name = "simple";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [ ];
-    };
+import ./make-test-python.nix ({
+  name = "simple";
 
-    nodes.machine =
-      { ... }:
-      {
-        imports = [ ../modules/profiles/minimal.nix ];
-      };
+  nodes.machine = { };
 
-    testScript = ''
-      start_all()
-      machine.wait_for_unit("multi-user.target")
-      machine.shutdown()
-    '';
-  }
-)
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("multi-user.target")
+    machine.shutdown()
+  '';
+})
