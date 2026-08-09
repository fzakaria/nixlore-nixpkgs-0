From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lib/tests/systems: restore platform invariant tests
Date: Sun, 09 Aug 2026 18:46:57 +0000
Message-ID: <550871.patch.3e76faa262e0@nixpkgs.nixlore.dev>
In-Reply-To: <550871@nixpkgs.nixlore.dev>
References: <550871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550871/commits/3e76faa262e0e22284436aa8c0ba9878f144e644
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/systems.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
index b1d3bc926d71..d20a4345d0ca 100644
--- a/lib/tests/systems.nix
+++ b/lib/tests/systems.nix
@@ -51,6 +51,33 @@ lib.runTests (
       expected = import ../platforms/generate.nix { inherit lib; };
     };
 
+    # These tests compare the generated lists with each other rather than with
+    # hand-written expectations, so adding a system doesn't require updating them.
+    # For example, testall fails if a system ends up in no kernel list, or in two.
+    testall =
+      with lib.systems.doubles;
+      mseteq all (
+        linux
+        ++ darwin
+        ++ freebsd
+        ++ openbsd
+        ++ netbsd
+        ++ illumos
+        ++ wasi
+        ++ windows
+        ++ cygwin
+        ++ embedded
+        ++ mmix
+        ++ js
+        ++ genode
+        ++ redox
+        ++ uefi
+      );
+    testgnu = with lib.systems.doubles; mseteq gnu linux; # ++ kfreebsd ++ ...
+    testunix =
+      with lib.systems.doubles;
+      mseteq unix (linux ++ darwin ++ freebsd ++ openbsd ++ netbsd ++ illumos ++ cygwin ++ redox);
+
     test_equals_example_x86_64-linux = {
       expr = lib.systems.equals (lib.systems.elaborate "x86_64-linux") (
         lib.systems.elaborate "x86_64-linux"
