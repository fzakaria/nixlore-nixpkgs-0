From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] flytectl.tests: fix the eval
Date: Tue, 14 Jul 2026 07:16:38 +0000
Message-ID: <541720.patch.b77af21c318e@nixpkgs.nixlore.dev>
In-Reply-To: <541720@nixpkgs.nixlore.dev>
References: <541720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541720/commits/b77af21c318e29d6af25218894a9b58d2f186676
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails on` master` as:

    $ nix build --no-link -f. flytectl.tests
    error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'flytectl-0.9.8-test-version'
         whose name attribute is located at pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'buildCommand' of derivation 'flytectl-0.9.8-test-version'
         at pkgs/build-support/trivial-builders/default.nix:81:17:
           80|         enableParallelBuilding = true;
           81|         inherit buildCommand name;
             |                 ^
           82|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'version' missing
       at pkgs/by-name/fl/flytectl/package.nix:52:19:
           51|     command = "flytectl version";
           52|     version = "v${finalAttrs.src.version}";
             |                   ^
           53|   };

(cherry picked from commit fd141a2647a7d0e8506c15b45b61a4af6f96a1ec)
---
 pkgs/by-name/fl/flytectl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flytectl/package.nix b/pkgs/by-name/fl/flytectl/package.nix
index fcd4c6abbf41..4a284a00ad29 100644
--- a/pkgs/by-name/fl/flytectl/package.nix
+++ b/pkgs/by-name/fl/flytectl/package.nix
@@ -49,7 +49,7 @@ buildGoModule (finalAttrs: {
   passthru.tests.version = testers.testVersion {
     package = finalAttrs.finalPackage;
     command = "flytectl version";
-    version = "v${finalAttrs.src.version}";
+    version = "v${finalAttrs.version}";
   };
 
   meta = {
