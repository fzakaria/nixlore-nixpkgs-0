From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/22] fetchGitProvider: lower tag-rev assetrion to rev passing value (revWithTag)
Date: Sun, 14 Jun 2026 16:08:38 +0000
Message-ID: <531707.patch.3d48b9dd3dd1@nixpkgs.nixlore.dev>
In-Reply-To: <531707@nixpkgs.nixlore.dev>
References: <531707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531707/commits/3d48b9dd3dd118cc46c44a7d447c4d7f46a4a542
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fetchgitprovider/default.nix              | 28 ++++++++++++++++---
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/fetchgitprovider/default.nix b/pkgs/build-support/fetchgitprovider/default.nix
index 1c9c9b87d80e..b9adba8cdf63 100644
--- a/pkgs/build-support/fetchgitprovider/default.nix
+++ b/pkgs/build-support/fetchgitprovider/default.nix
@@ -37,6 +37,10 @@ let
   # fetchzip may not be overridable when using external tools, for example nix-prefetch
   fetchzip =
     if args.fetchzip ? override then args.fetchzip.override { withUnzip = false; } else args.fetchzip;
+
+  checkRevTag =
+    rev: tag:
+    lib.throwIfNot (lib.xor (tag == null) (rev == null)) "fetchFromGitProvider requires one of either `rev` or `tag` to be provided (not both).";
 in
 lib.extendMkDerivation rec {
   constructDrv = {
@@ -48,8 +52,21 @@ lib.extendMkDerivation rec {
         # We prefer fetchzip in cases we don't need submodules as the hash
         # is more stable in that case.
         fetcher = if useFetchGit then fetchgit else fetchzip;
+        result = fetcher (finalAttrs: lib.removeAttrs (fpArgsExtended finalAttrs) [ "useFetchGit" ]);
       in
-      fetcher (finalAttrs: lib.removeAttrs (fpArgsExtended finalAttrs) [ "useFetchGit" ]);
+      if useFetchGit then
+        result.overrideAttrs (
+          finalAttrs: previousAttrs:
+          {
+            # Check revWithTag for fetchgit-constructed result derivation.
+            rev = checkRevTag finalAttrs.revCustom finalAttrs.tag (fetchgit.getRevWithTag {
+              inherit (finalAttrs) tag;
+              rev = finalAttrs.revCustom;
+            });
+          }
+        )
+      else
+        result;
     __functionArgs = lib.functionArgs fetchzip // lib.functionArgs fetchgit // faUseFetchGit;
   };
 
@@ -211,11 +228,14 @@ lib.extendMkDerivation rec {
             tag
             ;
 
-        # This rev is revWithTag
-          rev = fetchgit.getRevWithTag {
+          # This rev is revWithTag
+          # The checked attribute will only survive in the fetchzip branch (useFetchGit == false)
+          # but will be shadowed in the fetchgit branch.
+          # Special care need to be taken for the fetchgit constructor.
+          rev = checkRevTag finalAttrs.revCustom finalAttrs.tag (fetchgit.getRevWithTag {
             inherit (finalAttrs) tag;
             rev = finalAttrs.revCustom;
-          };
+          });
           revCustom = rev;
         };
 
