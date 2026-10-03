From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/wrappers: enforce target executable is ELF"
Date: Sat, 03 Oct 2026 14:52:07 +0000
Message-ID: <569862.patch.f515a2051f63@nixpkgs.nixlore.dev>
In-Reply-To: <569862@nixpkgs.nixlore.dev>
References: <569862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569862/commits/f515a2051f6338136d4481bcbc979bde4af9c11d
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/wrappers/default.nix | 18 +++---------------
 1 file changed, 3 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
index 7cc3a4f8e4b2..907b6ac01b21 100644
--- a/nixos/modules/security/wrappers/default.nix
+++ b/nixos/modules/security/wrappers/default.nix
@@ -361,19 +361,16 @@ in
 
     ###### wrappers consistency checks
     system.checks = lib.singleton (
-      pkgs.runCommandLocal "ensure-wrapper-integrity"
+      pkgs.runCommandLocal "ensure-all-wrappers-paths-exist"
         {
-          nativeBuildInputs = [
-            pkgs.libcap-text-verifier
-            pkgs.file
-          ];
+          nativeBuildInputs = [ pkgs.libcap-text-verifier ];
           preferLocalBuild = true;
         }
         ''
           # make sure we produce output
           mkdir -p $out
 
-          echo -n "Checking that Nix store paths of all wrapped programs exist and are ELF executables... "
+          echo -n "Checking that Nix store paths of all wrapped programs exist... "
           ${lib.toShellVar "wrappers" (lib.mapAttrs (n: v: v.source) wrappers)}
           for name in "''${!wrappers[@]}"; do
             path="''${wrappers[$name]}"
@@ -385,15 +382,6 @@ in
               test -t 1 && echo -ne '\033[0m'
               exit 1
             fi
-            magic=$(file --mime --brief --dereference "$path")
-            if ! [[ "$magic" =~ application/x-executable || "$magic" =~ application/x-pie-executable ]]; then
-              test -t 1 && echo -ne '\033[1;31m'
-              echo "FAIL"
-              echo "The target executable $path is not an ELF! This is a security risk."
-              echo "Script wrappers (e.g. bash or python) are commonly susceptible to dangerous env var injections."
-              test -t 1 && echo -ne '\033[0m'
-              exit 1
-            fi
           done
           echo "OK"
 
