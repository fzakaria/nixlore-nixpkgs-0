From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lib/tests/systems: check which platforms contain the primary systems
Date: Sun, 09 Aug 2026 18:46:58 +0000
Message-ID: <550871.patch.9cda3d37abf4@nixpkgs.nixlore.dev>
In-Reply-To: <550871@nixpkgs.nixlore.dev>
References: <550871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550871/commits/9cda3d37abf410d8871d85894dce1456e5c491dd
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't do this for every platform, but these are the big three and
deserve a little known-answer testing.
---
 lib/tests/systems.nix | 40 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
index d20a4345d0ca..2e3a82890f47 100644
--- a/lib/tests/systems.nix
+++ b/lib/tests/systems.nix
@@ -10,6 +10,8 @@ let
     expected = lib.sort lib.lessThan y;
   };
 
+  platformsContaining = system: lib.attrNames (lib.filterAttrs (_: lib.elem system) lib.platforms);
+
   /*
     Try to convert an elaborated system back to a simple string. If not possible,
     return null. So we have the property:
@@ -78,6 +80,44 @@ lib.runTests (
       with lib.systems.doubles;
       mseteq unix (linux ++ darwin ++ freebsd ++ openbsd ++ netbsd ++ illumos ++ cygwin ++ redox);
 
+    # These tests guard against broken generation logic that moves a
+    # primary system into or out of a list erroneously.
+    test_platforms_containing_x86_64-linux = {
+      expr = platformsContaining "x86_64-linux";
+      expected = [
+        "all"
+        "gnu"
+        "linux"
+        "littleEndian"
+        "unix"
+        "x86"
+        "x86_64"
+      ];
+    };
+    test_platforms_containing_aarch64-linux = {
+      expr = platformsContaining "aarch64-linux";
+      expected = [
+        "aarch"
+        "aarch64"
+        "all"
+        "gnu"
+        "linux"
+        "littleEndian"
+        "unix"
+      ];
+    };
+    test_platforms_containing_aarch64-darwin = {
+      expr = platformsContaining "aarch64-darwin";
+      expected = [
+        "aarch"
+        "aarch64"
+        "all"
+        "darwin"
+        "littleEndian"
+        "unix"
+      ];
+    };
+
     test_equals_example_x86_64-linux = {
       expr = lib.systems.equals (lib.systems.elaborate "x86_64-linux") (
         lib.systems.elaborate "x86_64-linux"
