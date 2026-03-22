From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/wrappers: verify that capabilities strings are valid
Date: Sun, 22 Mar 2026 21:19:22 +0000
Message-ID: <502310.patch.6b93582064b5@nixpkgs.nixlore.dev>
In-Reply-To: <502310@nixpkgs.nixlore.dev>
References: <502310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502310/commits/6b93582064b52922b3229145f159b1dce7f7e5d8
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, an invalid capabilities string would cause the activation
script to fail completely, meaning all wrappers would be missing. This
causes unix_chkpwd to be missing, and thus all logins to fail.

See https://github.com/NixOS/nixpkgs/issues/398934.
---
 nixos/modules/security/wrappers/default.nix     | 17 +++++++++++++++--
 .../by-name/li/libcap-text-verifier/package.nix |  7 +++++++
 2 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
index f21d2f460f1a..907b6ac01b21 100644
--- a/nixos/modules/security/wrappers/default.nix
+++ b/nixos/modules/security/wrappers/default.nix
@@ -363,6 +363,7 @@ in
     system.checks = lib.singleton (
       pkgs.runCommandLocal "ensure-all-wrappers-paths-exist"
         {
+          nativeBuildInputs = [ pkgs.libcap-text-verifier ];
           preferLocalBuild = true;
         }
         ''
@@ -370,9 +371,7 @@ in
           mkdir -p $out
 
           echo -n "Checking that Nix store paths of all wrapped programs exist... "
-
           ${lib.toShellVar "wrappers" (lib.mapAttrs (n: v: v.source) wrappers)}
-
           for name in "''${!wrappers[@]}"; do
             path="''${wrappers[$name]}"
             if [[ "$path" =~ /nix/store ]] && [ ! -e "$path" ]; then
@@ -384,7 +383,21 @@ in
               exit 1
             fi
           done
+          echo "OK"
 
+          echo -n "Checking that all capabilities of all wrapped programs are valid... "
+          ${lib.toShellVar "capabilities" (lib.mapAttrs (n: v: v.capabilities) wrappers)}
+          for name in "''${!capabilities[@]}"; do
+            capability="''${capabilities[$name]}"
+            if ! libcap-text-verifier "$capability" > /dev/null; then
+              test -t 1 && echo -ne '\033[1;31m'
+              echo "FAIL"
+              echo "The capability $capability is invalid!"
+              echo 'Please, check the value of `security.wrappers."'$name'".capabilities`.'
+              test -t 1 && echo -ne '\033[0m'
+              exit 1
+            fi
+          done
           echo "OK"
         ''
     );
diff --git a/pkgs/by-name/li/libcap-text-verifier/package.nix b/pkgs/by-name/li/libcap-text-verifier/package.nix
index f97e87b8224e..832d8efe2822 100644
--- a/pkgs/by-name/li/libcap-text-verifier/package.nix
+++ b/pkgs/by-name/li/libcap-text-verifier/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   libcap,
+  nixosTests,
   stdenv,
 }:
 
@@ -17,6 +18,12 @@ stdenv.mkDerivation {
 
   doCheck = true;
 
+  passthru = {
+    tests = {
+      vm = nixosTests.wrappers;
+    };
+  };
+
   meta = {
     description = "Verify textual POSIX capability sets";
     license = lib.licenses.bsd3;
