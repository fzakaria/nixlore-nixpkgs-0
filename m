From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/22] fetchFromGitProvider: take and expect providerName
Date: Sun, 14 Jun 2026 16:08:40 +0000
Message-ID: <531707.patch.bec551aafdcb@nixpkgs.nixlore.dev>
In-Reply-To: <531707@nixpkgs.nixlore.dev>
References: <531707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531707/commits/bec551aafdcbf5fd381cffac9120066bbcbc5809
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix      |  4 +++-
 pkgs/build-support/fetchgitprovider/default.nix | 17 ++++++++++-------
 2 files changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 77368ecbb1e4..68b426d340cf 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -12,14 +12,16 @@ lib.makeOverridable (
       finalAttrs:
       {
         domain ? finalAttrs.githubBase,
-        functionName ? "fetchFromGitHub",
+        functionName ? "fetchFrom${finalAttrs.providerName}",
         githubBase ? "github.com",
+        providerName ? "GitHub",
         ...
       }:
       {
         inherit
           domain
           functionName
+          providerName
           ;
         derivationArgs = {
           inherit githubBase;
diff --git a/pkgs/build-support/fetchgitprovider/default.nix b/pkgs/build-support/fetchgitprovider/default.nix
index b9adba8cdf63..1516173ead19 100644
--- a/pkgs/build-support/fetchgitprovider/default.nix
+++ b/pkgs/build-support/fetchgitprovider/default.nix
@@ -75,6 +75,7 @@ lib.extendMkDerivation rec {
     "repo"
     "tag"
     "rev"
+    "providerName"
     "functionName"
     "private"
     "domain"
@@ -90,9 +91,9 @@ lib.extendMkDerivation rec {
     repo,
     tag ? null,
     rev ? null,
-    functionName ? "fetchFromGitHub",
-    # TODO(@ShamrockLee): Add back after reconstruction with lib.extendMkDerivation
-    # name ? repoRevToNameMaybe finalAttrs.repo (lib.revOrTag finalAttrs.revCustom finalAttrs.tag) "github",
+    providerName,
+    functionName ? "fetchFrom${finalAttrs.providerName}",
+    name ? repoRevToNameMaybe finalAttrs.repo (lib.revOrTag finalAttrs.revCustom finalAttrs.tag) (lib.toLower finalAttrs.providerName),
     private ? false,
     domain,
     varPrefix ? null,
@@ -220,12 +221,18 @@ lib.extendMkDerivation rec {
       )
       // privateAttrs
       // {
+        inherit
+          name
+          ;
+
         derivationArgs = derivationArgs // {
           inherit
             domain
             owner
+            providerName
             repo
             tag
+            useFetchGit
             ;
 
           # This rev is revWithTag
@@ -239,10 +246,6 @@ lib.extendMkDerivation rec {
           revCustom = rev;
         };
 
-        # TODO(@ShamrockLee): Change back to `inherit name;` after reconstruction with lib.extendMkDerivation
-        name =
-          args.name
-            or (repoRevToNameMaybe finalAttrs.repo (lib.revOrTag finalAttrs.revCustom finalAttrs.tag) "github");
         meta = newMeta;
       };
   in
