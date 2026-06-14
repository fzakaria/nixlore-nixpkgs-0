From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/22] fetchFromGitProvider: pass gitRepoUrl directly instead of passing via passthru
Date: Sun, 14 Jun 2026 16:08:44 +0000
Message-ID: <531707.patch.89c47df4ff91@nixpkgs.nixlore.dev>
In-Reply-To: <531707@nixpkgs.nixlore.dev>
References: <531707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531707/commits/89c47df4ff916bc9b1e8d2122dfe0ff9f3a5166a
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/fetchgitprovider/default.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/fetchgitprovider/default.nix b/pkgs/build-support/fetchgitprovider/default.nix
index 7dbe0d09777f..835e33dac2c5 100644
--- a/pkgs/build-support/fetchgitprovider/default.nix
+++ b/pkgs/build-support/fetchgitprovider/default.nix
@@ -194,8 +194,7 @@ lib.extendMkDerivation rec {
           useFetchGitArgsWDPassing
           // {
             inherit tag rev;
-            url = gitRepoUrl;
-            inherit passthru;
+            url = finalAttrs.gitRepoUrl;
           }
         else
           let
@@ -219,21 +218,19 @@ lib.extendMkDerivation rec {
               else
                 "${baseUrl}/archive/${revWithTag}.tar.gz";
             extension = "tar.gz";
-            passthru = {
-              inherit gitRepoUrl;
-            }
-            // passthru;
           }
       )
       // privateAttrs
       // {
         inherit
           name
+          passthru
           ;
 
         derivationArgs = derivationArgs // {
           inherit
             domain
+            gitRepoUrl
             netrcMachineName
             owner
             private
@@ -260,4 +257,13 @@ lib.extendMkDerivation rec {
       };
   in
   fetcherArgs // { inherit useFetchGit; };
+
+  transformDrv =
+    drv:
+    drv.overrideAttrs (
+      finalAttrs: previousAttrs:
+      {
+        passthru =  removeAttrs previousAttrs.passthru [ "gitRepoUrl" ];
+      }
+    );
 }
