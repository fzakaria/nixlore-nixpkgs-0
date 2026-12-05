From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/ldso: take the loader name from the expanded dynamic linker
Date: Sat, 05 Dec 2026 16:54:23 +0000
Message-ID: <598019.patch.ec64442b5f4b@nixpkgs.nixlore.dev>
In-Reply-To: <598019@nixpkgs.nixlore.dev>
References: <598019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598019/commits/ec64442b5f4b937fdd057afcde07c6ec550a861f
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/ldso.nix | 58 ++++++++++++++++++-----------------
 nixos/tests/stub-ld.nix       | 16 +++++++---
 2 files changed, 41 insertions(+), 33 deletions(-)

diff --git a/nixos/modules/config/ldso.nix b/nixos/modules/config/ldso.nix
index a626e3db0345..4062407c4cb9 100644
--- a/nixos/modules/config/ldso.nix
+++ b/nixos/modules/config/ldso.nix
@@ -7,17 +7,37 @@
 
 let
   inherit (lib)
-    last
-    splitString
+    concatLines
     mkOption
     types
     optionals
     ;
 
   libDir = pkgs.stdenv.hostPlatform.libDir;
-  ldsoBasename = builtins.unsafeDiscardStringContext (
-    last (splitString "/" pkgs.stdenv.cc.bintools.dynamicLinker)
-  );
+
+  ldsoRules =
+    path: target:
+    if isNull target then
+      [ "r ${path} - - - - -" ]
+    else
+      [
+        "d ${dirOf path} 0755 root root - -"
+        "L+ ${path} - - - - ${target}"
+      ];
+
+  # bintools-wrapper's dynamicLinker can be a shell glob (musl, and glibc on arm, power64, riscv and loongarch).
+  ldsoTmpfiles =
+    pkgs.runCommand "ldso-tmpfiles"
+      {
+        __structuredAttrs = true;
+        rules = concatLines (ldsoRules "/${libDir}/@ldso@" config.environment.ldso);
+      }
+      ''
+        ldso=$(basename "$(< ${pkgs.stdenv.cc.bintools}/nix-support/dynamic-linker)")
+        mkdir -p $out/lib/tmpfiles.d
+        printf '%s' "$rules" > $out/lib/tmpfiles.d/ldso.conf
+        substituteInPlace $out/lib/tmpfiles.d/ldso.conf --subst-var ldso
+      '';
 
   # Hard-code to avoid creating another instance of nixpkgs. Also avoids eval errors in some cases.
   libDir32 = "lib"; # pkgs.pkgsi686Linux.stdenv.hostPlatform.libDir
@@ -52,29 +72,11 @@ in
       }
     ];
 
-    systemd.tmpfiles.rules =
-      (
-        if isNull config.environment.ldso then
-          [
-            "r /${libDir}/${ldsoBasename} - - - - -"
-          ]
-        else
-          [
-            "d /${libDir} 0755 root root - -"
-            "L+ /${libDir}/${ldsoBasename} - - - - ${config.environment.ldso}"
-          ]
-      )
-      ++ optionals pkgs.stdenv.hostPlatform.isx86_64 (
-        if isNull config.environment.ldso32 then
-          [
-            "r /${libDir32}/${ldsoBasename32} - - - - -"
-          ]
-        else
-          [
-            "d /${libDir32} 0755 root root - -"
-            "L+ /${libDir32}/${ldsoBasename32} - - - - ${config.environment.ldso32}"
-          ]
-      );
+    systemd.tmpfiles.packages = [ ldsoTmpfiles ];
+
+    systemd.tmpfiles.rules = optionals pkgs.stdenv.hostPlatform.isx86_64 (
+      ldsoRules "/${libDir32}/${ldsoBasename32}" config.environment.ldso32
+    );
   };
 
   meta.maintainers = with lib.maintainers; [ tejing ];
diff --git a/nixos/tests/stub-ld.nix b/nixos/tests/stub-ld.nix
index a6ba3da49e54..a3b340de5e8e 100644
--- a/nixos/tests/stub-ld.nix
+++ b/nixos/tests/stub-ld.nix
@@ -22,7 +22,6 @@ import ./make-test-python.nix (
     testScript =
       let
         libDir = pkgs.stdenv.hostPlatform.libDir;
-        ldsoBasename = lib.last (lib.splitString "/" pkgs.stdenv.cc.bintools.dynamicLinker);
 
         test-exec =
           builtins.mapAttrs
@@ -41,11 +40,18 @@ import ./make-test-python.nix (
         exec-name = "rustic";
       in
       ''
+        import os
+
+        # dynamicLinker can be a shell glob; use the path the wrapper expanded.
+        ldso = "/${libDir}/" + os.path.basename(
+            open("${pkgs.stdenv.cc.bintools}/nix-support/dynamic-linker").read().strip()
+        )
+
         machine.start()
         machine.wait_for_unit("multi-user.target")
 
         with subtest("Check for stub (enabled, initial)"):
-            machine.succeed('test -L /${libDir}/${ldsoBasename}')
+            machine.succeed(f"test -L {ldso}")
 
         with subtest("Try FHS executable"):
             machine.copy_from_host('${test-exec.${pkgs.stdenv.hostPlatform.system}}','test-exec')
@@ -56,16 +62,16 @@ import ./make-test-python.nix (
             machine.succeed("/run/booted-system/specialisation/nostub/bin/switch-to-configuration test")
 
         with subtest("Check for stub (disabled)"):
-            machine.fail('test -e /${libDir}/${ldsoBasename}')
+            machine.fail(f"test -e {ldso}")
 
         with subtest("Create file in stub location (to be overwritten)"):
-            machine.succeed('mkdir -p /${libDir};touch /${libDir}/${ldsoBasename}')
+            machine.succeed(f"mkdir -p /${libDir}; touch {ldso}")
 
         with subtest("Re-enable stub"):
             machine.succeed("/run/booted-system/bin/switch-to-configuration test")
 
         with subtest("Check for stub (enabled, final)"):
-            machine.succeed('test -L /${libDir}/${ldsoBasename}')
+            machine.succeed(f"test -L {ldso}")
       '';
   }
 )
