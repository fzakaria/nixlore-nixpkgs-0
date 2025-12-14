From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "fetchurl, fetchgitlab: fix curlOpts extension"
Date: Sun, 14 Dec 2025 20:13:32 +0000
Message-ID: <470831.patch.58366ffe0c38@nixpkgs.nixlore.dev>
In-Reply-To: <470831@nixpkgs.nixlore.dev>
References: <470831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470831/commits/58366ffe0c3872cb1903b05ee355215af74b57e8
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgitlab/default.nix | 2 +-
 pkgs/build-support/fetchurl/default.nix    | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchgitlab/default.nix b/pkgs/build-support/fetchgitlab/default.nix
index 7ac209654967..8a2b0ffa31d6 100644
--- a/pkgs/build-support/fetchgitlab/default.nix
+++ b/pkgs/build-support/fetchgitlab/default.nix
@@ -94,7 +94,7 @@ lib.makeOverridable (
               cat > private-token <<EOF
               PRIVATE-TOKEN: ''$${varBase}PASSWORD
               EOF
-              curlOpts+=(--header @./private-token)
+              curlOpts="$curlOpts --header @./private-token"
             ''
         );
         netrcImpureEnvVars = [
diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 5d4f4e6dea15..763bf5429cc1 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -339,7 +339,7 @@ lib.extendMkDerivation {
         else
           ''
             ${netrcPhase}
-            curlOpts+=(--netrc-file "$PWD/netrc")
+            curlOpts="$curlOpts --netrc-file $PWD/netrc"
           '';
 
       inherit meta;
