From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixosTests.incus: support user storage permissions change >= 6.21
Date: Sat, 24 Jan 2026 02:23:23 +0000
Message-ID: <483243.patch.2fee3abec7ee@nixpkgs.nixlore.dev>
In-Reply-To: <483243@nixpkgs.nixlore.dev>
References: <483243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483243/commits/2fee3abec7ee5171068e151f1ce8c1474581ed33
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Users can now read pools, but not their config

(cherry picked from commit 667130a185b7845ff80b458fe853f6dd66caf11d)
---
 nixos/tests/incus/incus-tests.nix | 41 +++++++++++++++++++++----------
 1 file changed, 28 insertions(+), 13 deletions(-)

diff --git a/nixos/tests/incus/incus-tests.nix b/nixos/tests/incus/incus-tests.nix
index 10470b36a795..094a98e261ca 100644
--- a/nixos/tests/incus/incus-tests.nix
+++ b/nixos/tests/incus/incus-tests.nix
@@ -201,18 +201,33 @@ in
               server.succeed("systemctl --no-pager -l status apparmor.service")
               server.wait_for_unit("apparmor.service")
         ''
-    +
-      lib.optionalString cfg.feature.user # python
-        ''
-          with subtest("incus-user allows restricted access for users"):
-              server.fail("incus project show user-1000")
-              server.succeed("su - testuser bash -c 'incus list'")
-              # a project is created dynamically for the user
-              server.succeed("incus project show user-1000")
-              # users shouldn't be able to list storage pools
-              server.fail("su - testuser bash -c 'incus storage list'")
-              # user can create an instance
-              server.succeed("su - testuser bash -c 'incus create --empty'")
-        ''
+    + lib.optionalString cfg.feature.user (
+      # python
+      ''
+        with subtest("incus-user allows restricted access for users"):
+            server.fail("incus project show user-1000")
+            server.succeed("su - testuser bash -c 'incus list'")
+            # a project is created dynamically for the user
+            server.succeed("incus project show user-1000")
+            # user can create an instance
+            server.succeed("su - testuser bash -c 'incus create --empty'")
+      ''
+      + lib.optionalString (lib.versionOlder cfg.package.version "6.21") ''
+        # users shouldn't be able to list storage pools
+        server.fail("su - testuser bash -c 'incus storage list'")
+      ''
+      + lib.optionalString (lib.versionAtLeast cfg.package.version "6.21") ''
+        # users shouldn't be able to read storage pools
+        server.succeed("su - testuser bash -c 'incus storage list'")
+
+        # pre-check that there is a pool source
+        pool_source = server.succeed("incus storage get default source").strip()
+        assert pool_source == "/var/lib/incus/storage-pools/default", f"Expected pool source /var/lib/incus/storage-pools/default, got {pool_source}"
+
+        # users shouldn't be able to read storage pool config
+        code, pool_source = server.execute("su - testuser bash -c 'incus storage get default source'")
+        assert pool_source.strip() == "", f"Expected empty string, got {pool_source}"
+      ''
+    )
     + instanceScript;
 }
