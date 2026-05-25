From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tfenv.tests: fix the eval
Date: Mon, 25 May 2026 18:14:46 +0000
Message-ID: <524121.patch.9efc4173ed84@nixpkgs.nixlore.dev>
In-Reply-To: <524121@nixpkgs.nixlore.dev>
References: <524121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524121/commits/9efc4173ed84b2f497f9ff59935762a4ec906049
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails as:

    $ nix build --no-link -f. tfenv.tests
    error:
       … while evaluating the attribute 'version'
         at pkgs/by-name/tf/tfenv/package.nix:75:5:
           74|     updateScript = nix-update-script { };
           75|     tests.version = testers.testVersion {
             |     ^
           76|       package = finalAttrs.finalPackage.tfenv;

       … while evaluating the 'name' attribute of a derivation

       … while evaluating a branch condition
         at lib/strings.nix:2903:5:
         2902|     # First detect the common case of already valid strings, to speed those up
         2903|     if stringLength string <= 207 && okRegex string != null then
             |     ^
         2904|       unsafeDiscardStringContext string

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'tfenv' missing
       at pkgs/by-name/tf/tfenv/package.nix:76:17:
           75|     tests.version = testers.testVersion {
           76|       package = finalAttrs.finalPackage.tfenv;
             |                 ^
           77|     };
       Did you mean one of env or stdenv?
---
 pkgs/by-name/tf/tfenv/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tf/tfenv/package.nix b/pkgs/by-name/tf/tfenv/package.nix
index c716d38d6fe3..3f12a0818672 100644
--- a/pkgs/by-name/tf/tfenv/package.nix
+++ b/pkgs/by-name/tf/tfenv/package.nix
@@ -73,7 +73,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   passthru = {
     updateScript = nix-update-script { };
     tests.version = testers.testVersion {
-      package = finalAttrs.finalPackage.tfenv;
+      package = finalAttrs.finalPackage;
     };
   };
 
