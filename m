From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-cdk-cli.tests: fix the eval
Date: Wed, 24 Dec 2025 11:08:03 +0000
Message-ID: <473831.patch.14c11c8ca591@nixpkgs.nixlore.dev>
In-Reply-To: <473831@nixpkgs.nixlore.dev>
References: <473831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473831/commits/14c11c8ca591be1c160e274a2707eefe9eeca18d
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails on `master` as:

    $ nix build --no-link -f. aws-cdk-cli.tests
    error:
       … while evaluating the attribute 'version'
         at pkgs/by-name/aw/aws-cdk-cli/package.nix:104:5:
          103|   passthru = {
          104|     tests.version = testers.testVersion { package = finalAttrs.package; };
             |     ^
          105|     updateScript = nix-update-script {

       … while evaluating the 'name' attribute of a derivation

       … while evaluating a branch condition
         at lib/strings.nix:2882:5:
         2881|     # First detect the common case of already valid strings, to speed those up
         2882|     if stringLength string <= 207 && okRegex string != null then
             |     ^
         2883|       unsafeDiscardStringContext string

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'package' missing
       at pkgs/by-name/aw/aws-cdk-cli/package.nix:104:53:
          103|   passthru = {
          104|     tests.version = testers.testVersion { package = finalAttrs.package; };
             |                                                     ^
          105|     updateScript = nix-update-script {
---
 pkgs/by-name/aw/aws-cdk-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/aw/aws-cdk-cli/package.nix b/pkgs/by-name/aw/aws-cdk-cli/package.nix
index 2af3ec060406..0e9af39956b0 100644
--- a/pkgs/by-name/aw/aws-cdk-cli/package.nix
+++ b/pkgs/by-name/aw/aws-cdk-cli/package.nix
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
   dontFixup = true;
 
   passthru = {
-    tests.version = testers.testVersion { package = finalAttrs.package; };
+    tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
     updateScript = nix-update-script {
       extraArgs = [
         "--version-regex"
