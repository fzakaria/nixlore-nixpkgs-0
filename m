From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/22] fetchFromGitProvider: unify fetcherArg's derivationArgs
Date: Sun, 14 Jun 2026 16:08:36 +0000
Message-ID: <531707.patch.a6feb778982c@nixpkgs.nixlore.dev>
In-Reply-To: <531707@nixpkgs.nixlore.dev>
References: <531707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531707/commits/a6feb778982c6f1c29c1d2d8c40284b46b2127b6
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fetchgitprovider/default.nix              | 36 +++++++++----------
 1 file changed, 16 insertions(+), 20 deletions(-)

diff --git a/pkgs/build-support/fetchgitprovider/default.nix b/pkgs/build-support/fetchgitprovider/default.nix
index 48edb5c5b0df..a3c549b7ee84 100644
--- a/pkgs/build-support/fetchgitprovider/default.nix
+++ b/pkgs/build-support/fetchgitprovider/default.nix
@@ -164,13 +164,6 @@ mirrorArgs (
             inherit tag rev;
             url = gitRepoUrl;
             inherit passthru;
-            derivationArgs = derivationArgs // {
-              inherit
-                domain
-                owner
-                repo
-                ;
-            };
           }
         else
           let
@@ -194,19 +187,6 @@ mirrorArgs (
               else
                 "${baseUrl}/archive/${revWithTag}.tar.gz";
             extension = "tar.gz";
-            derivationArgs = derivationArgs // {
-              inherit
-                domain
-                owner
-                repo
-                tag
-                ;
-              rev = fetchgit.getRevWithTag {
-                inherit (finalAttrs) tag;
-                rev = finalAttrs.revCustom;
-              };
-              revCustom = rev;
-            };
             passthru = {
               inherit gitRepoUrl;
             }
@@ -215,6 +195,22 @@ mirrorArgs (
       )
       // privateAttrs
       // {
+        derivationArgs = derivationArgs // {
+          inherit
+            domain
+            owner
+            repo
+            tag
+            ;
+
+        # This rev is revWithTag
+          rev = fetchgit.getRevWithTag {
+            inherit (finalAttrs) tag;
+            rev = finalAttrs.revCustom;
+          };
+          revCustom = rev;
+        };
+
         # TODO(@ShamrockLee): Change back to `inherit name;` after reconstruction with lib.extendMkDerivation
         name =
           args.name
