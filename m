From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] [WIP] nixos/bulwark: use path type for file options
Date: Fri, 16 Oct 2026 17:47:25 +0000
Message-ID: <574920.patch.4219f3c4286d@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920/commits/4219f3c4286db3f9dfbb686cc4ae30275336e8f2
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/bulwark.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
index 45f6ae27fefd..141d357e1e10 100644
--- a/nixos/modules/services/web-apps/bulwark.nix
+++ b/nixos/modules/services/web-apps/bulwark.nix
@@ -39,6 +39,7 @@ let
     listOf
     nullOr
     package
+    path
     port
     str
     submodule
@@ -263,7 +264,7 @@ in
                   description = "OAuth client ID registered with your identity provider.";
                 };
                 clientSecretFile = mkOption {
-                  type = nullOr str;
+                  type = nullOr path;
                   description = "Path to a file containing the OAuth client secret (server-side only, never exposed to the browser).";
                 };
                 issuerUrl = mkOption {
@@ -311,7 +312,7 @@ in
           };
 
           sessionSecretFile = mkOption {
-            type = nullOr str;
+            type = nullOr path;
             description = ''
               Path to a file containing the secret key for encrypting "Remember me" sessions and settings sync data.
               Required for both "Remember me" and settings sync features.
@@ -400,7 +401,7 @@ in
           };
 
           pluginSigningKeyFile = mkOption {
-            type = str;
+            type = path;
             description = ''
               Path to a file containing an Ed25519 private key, which is used for signing plugins, so the browser can verify them.
 
@@ -422,7 +423,7 @@ in
 
         options = {
           passwordHashFile = mkOption {
-            type = str;
+            type = path;
             description = ''
               File containing the admin password hash
 
