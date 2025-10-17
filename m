From: =?utf-8?q?Carlos_Tom=C3=A9_Corti=C3=B1as?= <carlos.tome.cortinas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] Refactor tests/agda.nix to support more tests
Date: Fri, 17 Oct 2025 15:30:47 +0000
Message-ID: <452961.patch.ab75be0a25c1@nixpkgs.nixlore.dev>
In-Reply-To: <452961@nixpkgs.nixlore.dev>
References: <452961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452961/commits/ab75be0a25c1f5aad18fd75188113f163b084f9e
X-GitHub-Login: carlostome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS                    |  2 +-
 nixos/tests/agda.nix         | 47 ------------------------------------
 nixos/tests/agda/base.nix    | 47 ++++++++++++++++++++++++++++++++++++
 nixos/tests/agda/default.nix |  3 +++
 nixos/tests/all-tests.nix    |  4 ++-
 5 files changed, 54 insertions(+), 49 deletions(-)
 delete mode 100644 nixos/tests/agda.nix
 create mode 100644 nixos/tests/agda/base.nix
 create mode 100644 nixos/tests/agda/default.nix

diff --git a/ci/OWNERS b/ci/OWNERS
index b459a496cdf3..e03682addd23 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -343,7 +343,7 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /pkgs/top-level/agda-packages.nix         @NixOS/agda
 /pkgs/development/libraries/agda          @NixOS/agda
 /doc/languages-frameworks/agda.section.md @NixOS/agda
-/nixos/tests/agda.nix                     @NixOS/agda
+/nixos/tests/agda                         @NixOS/agda
 
 # Idris
 /pkgs/development/idris-modules @Infinisil
diff --git a/nixos/tests/agda.nix b/nixos/tests/agda.nix
deleted file mode 100644
index dfc733f4f576..000000000000
--- a/nixos/tests/agda.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ pkgs, ... }:
-
-let
-  hello-world = pkgs.writeText "hello-world" ''
-    {-# OPTIONS --guardedness #-}
-    open import IO
-    open import Level
-
-    main = run {0ℓ} (putStrLn "Hello World!")
-  '';
-in
-{
-  name = "agda";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [
-      alexarice
-      turion
-    ];
-  };
-
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      environment.systemPackages = [
-        (pkgs.agda.withPackages {
-          pkgs = p: [ p.standard-library ];
-        })
-      ];
-      virtualisation.memorySize = 2000; # Agda uses a lot of memory
-    };
-
-  testScript = ''
-    # Minimal script that typechecks
-    machine.succeed("touch TestEmpty.agda")
-    machine.succeed("agda TestEmpty.agda")
-
-    # Hello world
-    machine.succeed(
-        "cp ${hello-world} HelloWorld.agda"
-    )
-    machine.succeed("agda -l standard-library -i . -c HelloWorld.agda")
-    # Check execution
-    assert "Hello World!" in machine.succeed(
-        "./HelloWorld"
-    ), "HelloWorld does not run properly"
-  '';
-}
diff --git a/nixos/tests/agda/base.nix b/nixos/tests/agda/base.nix
new file mode 100644
index 000000000000..dfc733f4f576
--- /dev/null
+++ b/nixos/tests/agda/base.nix
@@ -0,0 +1,47 @@
+{ pkgs, ... }:
+
+let
+  hello-world = pkgs.writeText "hello-world" ''
+    {-# OPTIONS --guardedness #-}
+    open import IO
+    open import Level
+
+    main = run {0ℓ} (putStrLn "Hello World!")
+  '';
+in
+{
+  name = "agda";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [
+      alexarice
+      turion
+    ];
+  };
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      environment.systemPackages = [
+        (pkgs.agda.withPackages {
+          pkgs = p: [ p.standard-library ];
+        })
+      ];
+      virtualisation.memorySize = 2000; # Agda uses a lot of memory
+    };
+
+  testScript = ''
+    # Minimal script that typechecks
+    machine.succeed("touch TestEmpty.agda")
+    machine.succeed("agda TestEmpty.agda")
+
+    # Hello world
+    machine.succeed(
+        "cp ${hello-world} HelloWorld.agda"
+    )
+    machine.succeed("agda -l standard-library -i . -c HelloWorld.agda")
+    # Check execution
+    assert "Hello World!" in machine.succeed(
+        "./HelloWorld"
+    ), "HelloWorld does not run properly"
+  '';
+}
diff --git a/nixos/tests/agda/default.nix b/nixos/tests/agda/default.nix
new file mode 100644
index 000000000000..ab473aa9e495
--- /dev/null
+++ b/nixos/tests/agda/default.nix
@@ -0,0 +1,3 @@
+{ runTest }: {
+  base = runTest ./base.nix;
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d1eb5b439da0..490ffa11ed24 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -203,7 +203,9 @@ in
   adguardhome = runTest ./adguardhome.nix;
   aesmd = runTestOn [ "x86_64-linux" ] ./aesmd.nix;
   agate = runTest ./web-servers/agate.nix;
-  agda = runTest ./agda.nix;
+  agda = import ./agda {
+    inherit runTest;
+  };
   age-plugin-tpm-decrypt = runTest ./age-plugin-tpm-decrypt.nix;
   agnos = discoverTests (import ./agnos.nix);
   agorakit = runTest ./web-apps/agorakit.nix;
