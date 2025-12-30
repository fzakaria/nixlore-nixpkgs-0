From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] nixos/ncps: types.str -> types.path
Date: Tue, 30 Dec 2025 22:10:47 +0000
Message-ID: <475423.patch.de1b9a1308c8@nixpkgs.nixlore.dev>
In-Reply-To: <475423@nixpkgs.nixlore.dev>
References: <475423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475423/commits/de1b9a1308c8716ac13de04c4769a1f3916af177
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change all types.str that are supposed to hold an absolute path to
types.str.
---
 nixos/modules/services/networking/ncps.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/networking/ncps.nix b/nixos/modules/services/networking/ncps.nix
index a22c815c094e..7282dcffb938 100644
--- a/nixos/modules/services/networking/ncps.nix
+++ b/nixos/modules/services/networking/ncps.nix
@@ -202,7 +202,7 @@ in
         };
 
         secretKeyPath = lib.mkOption {
-          type = lib.types.nullOr lib.types.str;
+          type = lib.types.nullOr lib.types.path;
           default = null;
           description = ''
             The path to load the secretKey for signing narinfos. Leave this
@@ -212,7 +212,7 @@ in
 
         storage = {
           local = lib.mkOption {
-            type = lib.types.str;
+            type = lib.types.path;
             default = "/var/lib/ncps";
             description = ''
               The local directory for storing configuration and cached store
@@ -257,14 +257,14 @@ in
                   };
 
                   accessKeyIdPath = lib.mkOption {
-                    type = lib.types.str;
+                    type = lib.types.path;
                     description = ''
                       The path to a file containing only the access-key-id.
                     '';
                   };
 
                   secretAccessKeyPath = lib.mkOption {
-                    type = lib.types.str;
+                    type = lib.types.path;
                     description = ''
                       The path to a file containing only the secret-access-key.
                     '';
@@ -280,7 +280,7 @@ in
         };
 
         tempPath = lib.mkOption {
-          type = lib.types.str;
+          type = lib.types.path;
           default = "/tmp";
           description = ''
             The path to the temporary directory that is used by the cache to download NAR files
@@ -347,7 +347,7 @@ in
       };
 
       netrcFile = lib.mkOption {
-        type = lib.types.nullOr lib.types.str;
+        type = lib.types.nullOr lib.types.path;
         default = null;
         example = "/etc/nix/netrc";
         description = ''
