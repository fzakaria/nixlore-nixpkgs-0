From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/22] fetchFromGitProvider: accept netrcMachineName
Date: Sun, 14 Jun 2026 16:08:42 +0000
Message-ID: <531707.patch.5f6ee9ce96fa@nixpkgs.nixlore.dev>
In-Reply-To: <531707@nixpkgs.nixlore.dev>
References: <531707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531707/commits/5f6ee9ce96fa2ac76f634c3cf73294155a7ca863
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix      | 11 ++++++++++-
 pkgs/build-support/fetchgitprovider/default.nix |  8 ++++----
 2 files changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 68b426d340cf..932d79d20e01 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -16,13 +16,22 @@ lib.makeOverridable (
         githubBase ? "github.com",
         providerName ? "GitHub",
         ...
-      }:
+      }@args:
       {
         inherit
           domain
           functionName
           providerName
           ;
+
+        netrcMachineName =
+          args.netrcMachineName or (
+            if finalAttrs.domain == "github.com" && !finalAttrs.useFetchGit then
+              "api.github.com"
+            else
+              finalAttrs.domain
+          );
+
         derivationArgs = {
           inherit githubBase;
         };
diff --git a/pkgs/build-support/fetchgitprovider/default.nix b/pkgs/build-support/fetchgitprovider/default.nix
index 9c3393091ece..52b11fde19d4 100644
--- a/pkgs/build-support/fetchgitprovider/default.nix
+++ b/pkgs/build-support/fetchgitprovider/default.nix
@@ -81,6 +81,7 @@ lib.extendMkDerivation rec {
     "functionName"
     "private"
     "domain"
+    "netrcMachineName"
     "varPrefix"
     "derivationArgs"
   ]
@@ -99,6 +100,7 @@ lib.extendMkDerivation rec {
     private ? false,
     domain,
     varPrefix ? null,
+    netrcMachineName ? finalAttrs.domain,
     passthru ? { },
     meta ? { },
     derivationArgs ? { },
@@ -162,16 +164,13 @@ lib.extendMkDerivation rec {
         # When using private repos:
         # - Fetching with git works using https://github.com but not with the GitHub API endpoint
         # - Fetching a tarball from a private repo requires to use the GitHub API endpoint
-        let
-          machineName = if domain == "github.com" && !useFetchGit then "api.github.com" else domain;
-        in
         nullIfNot finalAttrs.private ''
           if [ -z "''$${varBase}USERNAME" -o -z "''$${varBase}PASSWORD" ]; then
             echo "Error: Private ${functionName} requires the nix building process (nix-daemon in multi user mode) to have the ${varBase}USERNAME and ${varBase}PASSWORD env vars set." >&2
             exit 1
           fi
           cat > netrc <<EOF
-          machine ${machineName}
+          machine $netrcMachineName
                   login ''$${varBase}USERNAME
                   password ''$${varBase}PASSWORD
           EOF
@@ -231,6 +230,7 @@ lib.extendMkDerivation rec {
         derivationArgs = derivationArgs // {
           inherit
             domain
+            netrcMachineName
             owner
             private
             providerName
