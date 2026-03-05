From: "Pasha Fistanto" <fistanto@ibr.cs.tu-bs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixosTests.syncthing-folders: Test IDs with white space
Date: Thu, 05 Mar 2026 13:09:54 +0000
Message-ID: <496885.patch.0233be9d19a2@nixpkgs.nixlore.dev>
In-Reply-To: <496885@nixpkgs.nixlore.dev>
References: <496885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496885/commits/0233be9d19a23ca9bfb34d3c1ca273b4b1bda611
X-GitHub-Login: s1syph0s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/syncthing/folders.nix | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/nixos/tests/syncthing/folders.nix b/nixos/tests/syncthing/folders.nix
index 264b2307aa39..0e5850ed7632 100644
--- a/nixos/tests/syncthing/folders.nix
+++ b/nixos/tests/syncthing/folders.nix
@@ -50,6 +50,12 @@ in
               ];
               ignorePatterns = [ ];
             };
+            folders."foo bar" = {
+              path = "/var/lib/syncthing/foo-bar";
+              devices = [
+                "b"
+              ];
+            };
           };
         };
       };
@@ -88,6 +94,16 @@ in
                 "notB"
               ];
             };
+            # Test how we handle white spaces in folder IDs
+            folders."foo bar" = {
+              path = "/var/lib/syncthing/foo-bar";
+              devices = [
+                "a"
+              ];
+              ignorePatterns = [
+                "notB"
+              ];
+            };
           };
         };
       };
@@ -183,5 +199,20 @@ in
     # Check that files have been correctly ignored
     b.fail("cat /var/lib/syncthing/baz/notB")
     c.fail("cat /var/lib/syncthing/baz/notC")
+
+    # Test foo bar
+
+    a.wait_for_file("/var/lib/syncthing/foo-bar")
+    b.wait_for_file("/var/lib/syncthing/foo-bar")
+
+    a.succeed("echo a2b > /var/lib/syncthing/foo-bar/a2b")
+    a.succeed("echo a2b > /var/lib/syncthing/foo-bar/notB")
+    b.succeed("echo b2a > /var/lib/syncthing/foo-bar/b2a")
+
+    a.wait_for_file("/var/lib/syncthing/foo-bar/b2a")
+    b.wait_for_file("/var/lib/syncthing/foo-bar/a2b")
+
+    # Check that file has been correctly ignored
+    b.fail("cat /var/lib/syncthing/foo-bar/notB")
   '';
 }
