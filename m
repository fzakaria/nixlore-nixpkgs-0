From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] nixos-vars: fix failing test
Date: Wed, 29 Jul 2026 18:52:35 +0000
Message-ID: <547171.patch.fdbed44fa298@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/fdbed44fa29810d9ebd053ffd1155d9e5a1c0fe2
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aditionally, add an extra assertion just in case :p
---
 nixos/tests/nixos-vars/basic-generators/default.nix | 1 +
 nixos/tests/nixos-vars/collect-vars-scripts.nix     | 4 ++--
 pkgs/by-name/ni/nixos-vars/src/nixos_vars/config.py | 3 ++-
 3 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/nixos-vars/basic-generators/default.nix b/nixos/tests/nixos-vars/basic-generators/default.nix
index 977069e87e0f..5a5f0081b0be 100644
--- a/nixos/tests/nixos-vars/basic-generators/default.nix
+++ b/nixos/tests/nixos-vars/basic-generators/default.nix
@@ -44,6 +44,7 @@
 
     machine.succeed("mkdir /tmp/system")
     machine.succeed("nixos-vars deploy -l /tmp/system -f /etc/nixos/config2.nix")
+    t.assertIn("Hewwo placeholder!!", machine.succeed("cat /tmp/system/tmp/vars-demo/example/example"))
     t.assertIn("< Hewwo placeholder!! >", machine.succeed("cat /tmp/system/tmp/vars-demo/derived/derived2"))
 
     # We haven't yet implemented this!
diff --git a/nixos/tests/nixos-vars/collect-vars-scripts.nix b/nixos/tests/nixos-vars/collect-vars-scripts.nix
index 7298149b112f..6b280ff02d61 100644
--- a/nixos/tests/nixos-vars/collect-vars-scripts.nix
+++ b/nixos/tests/nixos-vars/collect-vars-scripts.nix
@@ -15,8 +15,8 @@ let
   derivations = [
     (lib.mapAttrsToList (_: x: [
       x.delete
-      x.deploy
-      x.deployLocal
+      x.deploy.local
+      x.deploy.remote
       x.exists
       x.fixup
       x.get
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/config.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/config.py
index f1466ec3b53d..ecba9274464a 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/config.py
+++ b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/config.py
@@ -167,7 +167,8 @@ class VarsConfig:
                 continue
 
             for file in generator.files.values():
-                if no_local and file.local:
+                # Checks that no_local implies !file.local
+                if not no_local or no_local and not file.local:
                     files.append((generator.name, file.name))
 
         return files
