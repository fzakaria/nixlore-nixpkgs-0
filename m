From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchurl, fetchgitlab: fix curlOpts extension
Date: Sat, 13 Dec 2025 21:51:02 +0000
Message-ID: <470550.patch.3db11767a99a@nixpkgs.nixlore.dev>
In-Reply-To: <470550@nixpkgs.nixlore.dev>
References: <470550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470550/commits/3db11767a99a908235c6209caac986316e300b89
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #464475 enables __structuredAttrs and makes curlOpts a bash array.
Consequently, it must be extended as such to be effective.

See also https://github.com/NixOS/nixpkgs/pull/464475#issuecomment-3649765507
---
 pkgs/build-support/fetchgitlab/default.nix | 2 +-
 pkgs/build-support/fetchurl/default.nix    | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchgitlab/default.nix b/pkgs/build-support/fetchgitlab/default.nix
index 8a2b0ffa31d6..7ac209654967 100644
--- a/pkgs/build-support/fetchgitlab/default.nix
+++ b/pkgs/build-support/fetchgitlab/default.nix
@@ -94,7 +94,7 @@ lib.makeOverridable (
               cat > private-token <<EOF
               PRIVATE-TOKEN: ''$${varBase}PASSWORD
               EOF
-              curlOpts="$curlOpts --header @./private-token"
+              curlOpts+=(--header @./private-token)
             ''
         );
         netrcImpureEnvVars = [
diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 8d3283039f11..b573860829fe 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -339,7 +339,7 @@ lib.extendMkDerivation {
         else
           ''
             ${netrcPhase}
-            curlOpts="$curlOpts --netrc-file $PWD/netrc"
+            curlOpts+=(--netrc-file "$PWD/netrc")
           '';
 
       inherit meta;
